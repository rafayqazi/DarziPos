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
}
