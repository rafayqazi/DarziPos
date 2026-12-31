import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../constants/app_constants.dart';
import '../database/app_database.dart';

class ZipBackupService {
  ZipBackupService({
    required this.documentsDirectory,
    required this.outputDirectory,
  });

  final Directory documentsDirectory;
  final Directory outputDirectory;

  static const _formatVersion = 1;
  static const _uuid = Uuid();

  static Future<ZipBackupService> forApp() async {
    return ZipBackupService(
      documentsDirectory: await getApplicationDocumentsDirectory(),
      outputDirectory: await getTemporaryDirectory(),
    );
  }

  File get _databaseFile =>
      File(p.join(documentsDirectory.path, AppConstants.databaseFileName));

  Directory get _mediaDirectory =>
      Directory(p.join(documentsDirectory.path, 'media'));

  Future<File> createBackup(AppDatabase database) async {
    if (!await _databaseFile.exists()) {
      throw StateError('The local database file was not found.');
    }
    final checkpoint = await database
        .customSelect('PRAGMA wal_checkpoint(TRUNCATE)')
        .getSingle();
    if (checkpoint.read<int>('busy') != 0) {
      throw StateError('The database is busy. Try the backup again shortly.');
    }

    final archive = Archive();
    final fileNames = <String>[AppConstants.databaseFileName];
    archive.addFile(
      ArchiveFile.bytes(
        AppConstants.databaseFileName,
        await _databaseFile.readAsBytes(),
      ),
    );

    if (await _mediaDirectory.exists()) {
      final entities = await _mediaDirectory
          .list(recursive: true, followLinks: false)
          .toList();
      for (final entity in entities.whereType<File>()) {
        final relativePath = p.relative(
          entity.path,
          from: _mediaDirectory.path,
        );
        final archivePath = p.posix.join('media', _portablePath(relativePath));
        fileNames.add(archivePath);
        archive.addFile(
          ArchiveFile.bytes(archivePath, await entity.readAsBytes()),
        );
      }
    }

    final manifest = <String, Object>{
      'format': 'DarziPOSBackup',
      'formatVersion': _formatVersion,
      'schemaVersion': database.schemaVersion,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
      'files': fileNames,
    };
    archive.addFile(ArchiveFile.string('manifest.json', jsonEncode(manifest)));

    await outputDirectory.create(recursive: true);
    final timestamp = DateTime.now()
        .toIso8601String()
        .replaceAll(':', '-')
        .replaceAll('.', '-');
    final output = File(
      p.join(outputDirectory.path, 'DarziPOS-Backup-$timestamp.zip'),
    );
    await output.writeAsBytes(ZipEncoder().encode(archive), flush: true);
    return output;
  }

  Future<void> restoreBackup({
    required File backupFile,
    required AppDatabase currentDatabase,
  }) async {
    if (!await backupFile.exists()) {
      throw ArgumentError.value(
        backupFile.path,
        'backupFile',
        'File not found.',
      );
    }
    final staging = Directory(
      p.join(documentsDirectory.path, '.restore-${_uuid.v4()}'),
    );
    final oldDatabase = File('${_databaseFile.path}.restore-previous');
    final oldMedia = Directory('${_mediaDirectory.path}.restore-previous');
    var databaseClosed = false;
    var oldDatabaseMoved = false;
    var oldMediaMoved = false;
    var newDatabaseMoved = false;
    var newMediaMoved = false;

    try {
      final validatedFiles = await _extractAndValidate(backupFile, staging);
      final stagedDatabase = File(
        p.join(staging.path, AppConstants.databaseFileName),
      );
      final stagedMedia = Directory(p.join(staging.path, 'media'));
      await stagedMedia.create(recursive: true);
      if (!validatedFiles.contains(AppConstants.databaseFileName)) {
        throw const FormatException('Backup database is missing.');
      }
      final checkpoint = await currentDatabase
          .customSelect('PRAGMA wal_checkpoint(TRUNCATE)')
          .getSingle();
      if (checkpoint.read<int>('busy') != 0) {
        throw StateError('The database is busy. Try restoring again shortly.');
      }
      await currentDatabase.close();
      databaseClosed = true;

      await _verifyDatabase(stagedDatabase);

      if (await oldDatabase.exists()) await oldDatabase.delete();
      if (await oldMedia.exists()) await oldMedia.delete(recursive: true);
      if (await _databaseFile.exists()) {
        await _databaseFile.rename(oldDatabase.path);
        oldDatabaseMoved = true;
      }
      if (await _mediaDirectory.exists()) {
        await _mediaDirectory.rename(oldMedia.path);
        oldMediaMoved = true;
      }
      await stagedDatabase.rename(_databaseFile.path);
      newDatabaseMoved = true;
      await stagedMedia.rename(_mediaDirectory.path);
      newMediaMoved = true;

      if (oldDatabaseMoved && await oldDatabase.exists()) {
        await oldDatabase.delete();
      }
      if (oldMediaMoved && await oldMedia.exists()) {
        await oldMedia.delete(recursive: true);
      }
    } catch (_) {
      if (databaseClosed) {
        if (newDatabaseMoved && await _databaseFile.exists()) {
          await _databaseFile.delete();
        }
        if (newMediaMoved && await _mediaDirectory.exists()) {
          await _mediaDirectory.delete(recursive: true);
        }
        if (oldDatabaseMoved && await oldDatabase.exists()) {
          await oldDatabase.rename(_databaseFile.path);
        }
        if (oldMediaMoved && await oldMedia.exists()) {
          await oldMedia.rename(_mediaDirectory.path);
        }
      }
      rethrow;
    } finally {
      if (await staging.exists()) await staging.delete(recursive: true);
      if (databaseClosed) {
        for (final suffix in ['-wal', '-shm']) {
          final sidecar = File('${_databaseFile.path}$suffix');
          if (await sidecar.exists()) await sidecar.delete();
        }
      }
    }
  }

  Future<Set<String>> _extractAndValidate(
    File backupFile,
    Directory staging,
  ) async {
    final archive = ZipDecoder().decodeBytes(await backupFile.readAsBytes());
    final entries = <String, ArchiveFile>{};
    for (final entry in archive.files) {
      if (!entry.isFile || entry.isSymbolicLink) continue;
      if (entries.containsKey(entry.name)) {
        throw const FormatException('Backup contains duplicate file paths.');
      }
      entries[entry.name] = entry;
    }
    final manifestEntry = entries.remove('manifest.json');
    if (manifestEntry == null) {
      throw const FormatException('Backup manifest is missing.');
    }
    final decodedManifest = jsonDecode(utf8.decode(manifestEntry.content));
    final schemaVersion = decodedManifest is Map<String, dynamic>
        ? decodedManifest['schemaVersion']
        : null;
    if (decodedManifest is! Map<String, dynamic> ||
        decodedManifest['format'] != 'DarziPOSBackup' ||
        decodedManifest['formatVersion'] != _formatVersion ||
        schemaVersion is! int ||
        schemaVersion < 1 ||
        schemaVersion > AppConstants.schemaVersion ||
        decodedManifest['createdAt'] is! String ||
        DateTime.tryParse(decodedManifest['createdAt'] as String) == null ||
        decodedManifest['files'] is! List) {
      throw const FormatException(
        'Backup format or database schema version is not supported.',
      );
    }
    final manifestPaths = (decodedManifest['files'] as List)
        .whereType<String>()
        .toSet();
    if (manifestPaths.length != (decodedManifest['files'] as List).length ||
        manifestPaths.length != entries.length ||
        !manifestPaths.contains(AppConstants.databaseFileName) ||
        manifestPaths.contains('manifest.json') ||
        !manifestPaths.containsAll(entries.keys)) {
      throw const FormatException('Backup manifest does not match its files.');
    }

    await staging.create(recursive: true);
    for (final entry in entries.entries) {
      final relative = entry.key;
      if (relative != AppConstants.databaseFileName &&
          !relative.startsWith('media/')) {
        throw const FormatException('Backup contains an unexpected file path.');
      }
      if (relative.contains('\\') ||
          relative.contains(':') ||
          p.isAbsolute(relative)) {
        throw const FormatException('Backup contains an unsafe file path.');
      }
      final segments = relative.split('/');
      if (segments.any(
        (segment) => segment.isEmpty || segment == '.' || segment == '..',
      )) {
        throw const FormatException('Backup contains an unsafe file path.');
      }
      final targetPath = p.normalize(p.joinAll([staging.path, ...segments]));
      if (!p.isWithin(staging.path, targetPath)) {
        throw const FormatException('Backup contains an unsafe file path.');
      }
      final target = File(targetPath);
      await target.parent.create(recursive: true);
      await target.writeAsBytes(entry.value.content, flush: true);
    }
    return manifestPaths;
  }

  Future<void> _verifyDatabase(File file) async {
    if (!await file.exists()) {
      throw const FormatException('Backup database is missing.');
    }
    final database = AppDatabase(NativeDatabase(file));
    try {
      await database.select(database.shopSettings).get();
    } finally {
      await database.close();
    }
  }

  String _portablePath(String path) => path.replaceAll('\\', '/');
}
