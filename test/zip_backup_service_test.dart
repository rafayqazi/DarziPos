import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:darzipos/core/constants/app_constants.dart';
import 'package:darzipos/core/database/app_database.dart';
import 'package:darzipos/core/database/app_repository.dart';
import 'package:darzipos/core/backup/zip_backup_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory documents;
  late Directory output;
  late ZipBackupService service;

  setUp(() async {
    documents = await Directory.systemTemp.createTemp('darzipos-docs-');
    output = await Directory.systemTemp.createTemp('darzipos-backups-');
    service = ZipBackupService(
      documentsDirectory: documents,
      outputDirectory: output,
    );
  });

  tearDown(() async {
    await documents.delete(recursive: true);
    await output.delete(recursive: true);
  });

  test(
    'backup includes database, media and validated manifest then restores',
    () async {
      final databaseFile = File(
        p.join(documents.path, AppConstants.databaseFileName),
      );
      final database = AppDatabase(NativeDatabase(databaseFile));
      final repository = AppRepository(database);
      await repository.createCustomer(
        const CustomerDraft(fullName: 'Backup Customer'),
      );
      final mediaFile = File(p.join(documents.path, 'media', 'photo.jpg'));
      await mediaFile.parent.create(recursive: true);
      await mediaFile.writeAsBytes([1, 2, 3, 4]);

      final backup = await service.createBackup(database);
      expect(await backup.exists(), isTrue);
      final archive = ZipDecoder().decodeBytes(await backup.readAsBytes());
      final manifestFile = archive.files.singleWhere(
        (entry) => entry.name == 'manifest.json',
      );
      final manifest =
          jsonDecode(utf8.decode(manifestFile.content)) as Map<String, dynamic>;
      expect(manifest['format'], 'DarziPOSBackup');
      expect(manifest['schemaVersion'], AppConstants.schemaVersion);
      expect(manifest['files'], contains('media/photo.jpg'));
      await database.close();

      final currentDatabase = AppDatabase(NativeDatabase(databaseFile));
      final currentRepository = AppRepository(currentDatabase);
      await currentRepository.createCustomer(
        const CustomerDraft(fullName: 'Record to replace'),
      );
      await mediaFile.writeAsBytes([9, 9]);
      await service.restoreBackup(
        backupFile: backup,
        currentDatabase: currentDatabase,
      );

      final restored = AppDatabase(NativeDatabase(databaseFile));
      final customers = await restored.select(restored.customers).get();
      expect(customers.map((customer) => customer.fullName), [
        'Backup Customer',
      ]);
      expect(await mediaFile.readAsBytes(), [1, 2, 3, 4]);
      await restored.close();
    },
  );

  test(
    'restore rejects missing manifest without changing live database',
    () async {
      final databaseFile = File(
        p.join(documents.path, AppConstants.databaseFileName),
      );
      final database = AppDatabase(NativeDatabase(databaseFile));
      await AppRepository(database)
          .createCustomer(const CustomerDraft(fullName: 'Keep This Record'));
      final invalidFile = File(p.join(output.path, 'invalid.zip'));
      final invalidArchive = Archive()
        ..addFile(ArchiveFile.string('not-a-manifest.txt', 'invalid'));
      await invalidFile.writeAsBytes(ZipEncoder().encode(invalidArchive));

      await expectLater(
        service.restoreBackup(
          backupFile: invalidFile,
          currentDatabase: database,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        (await database.select(database.customers).get()).single.fullName,
        'Keep This Record',
      );
      await database.close();
    },
  );

  test('restores version 1 backups through the schema migration', () async {
    final databaseFile = File(
      p.join(documents.path, AppConstants.databaseFileName),
    );
    final database = AppDatabase(NativeDatabase(databaseFile));
    await AppRepository(database).ensureShopSettings();
    final backup = await service.createBackup(database);
    await database.close();

    final legacyDatabaseFile = File(p.join(output.path, 'legacy.sqlite'));
    await databaseFile.copy(legacyDatabaseFile.path);
    final legacyDatabase = AppDatabase(NativeDatabase(legacyDatabaseFile));
    await legacyDatabase.customStatement(
      'ALTER TABLE shop_settings DROP COLUMN auth_password_hash',
    );
    await legacyDatabase.customStatement(
      'ALTER TABLE shop_settings DROP COLUMN app_pin_hash',
    );
    await legacyDatabase.customStatement('PRAGMA user_version = 1');
    await legacyDatabase.close();

    final archive = ZipDecoder().decodeBytes(await backup.readAsBytes());
    final versionOneArchive = Archive();
    for (final entry in archive.files.where((entry) => entry.isFile)) {
      if (entry.name == 'manifest.json') {
        final manifest =
            jsonDecode(utf8.decode(entry.content)) as Map<String, dynamic>;
        manifest['schemaVersion'] = 1;
        versionOneArchive.addFile(
          ArchiveFile.string('manifest.json', jsonEncode(manifest)),
        );
      } else if (entry.name == AppConstants.databaseFileName) {
        final content = await legacyDatabaseFile.readAsBytes();
        versionOneArchive.addFile(
          ArchiveFile(entry.name, content.length, content),
        );
      } else {
        versionOneArchive.addFile(entry);
      }
    }
    final versionOneBackup = File(p.join(output.path, 'version-one.zip'));
    await versionOneBackup.writeAsBytes(ZipEncoder().encode(versionOneArchive));

    final currentDatabase = AppDatabase(NativeDatabase(databaseFile));
    await service.restoreBackup(
      backupFile: versionOneBackup,
      currentDatabase: currentDatabase,
    );

    final restored = AppDatabase(NativeDatabase(databaseFile));
    final settings = await restored.select(restored.shopSettings).getSingle();
    expect(settings.authPasswordHash, isNull);
    expect(settings.appPinHash, isNull);
    await restored.close();
  });
}
