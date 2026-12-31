import 'dart:io';

import 'package:archive/archive.dart';
import 'package:darzipos/core/backup/excel_export_service.dart';
import 'package:darzipos/core/database/app_database.dart';
import 'package:darzipos/core/database/app_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late AppRepository repository;
  late Directory outputDirectory;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    repository = AppRepository(database);
    outputDirectory = await Directory.systemTemp.createTemp('darzipos-xlsx-');
  });

  tearDown(() async {
    await database.close();
    await outputDirectory.delete(recursive: true);
  });

  test(
    'exports monthly Khata and order sheets into a valid XLSX package',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'Excel Customer', phone: '03001234567'),
      );
      await repository.createOrder(
        OrderDraft(
          customerId: customerId,
          bookingDate: DateTime(2026, 12, 12),
          dueDate: DateTime(2026, 12, 20),
          items: const [
            OrderItemDraft(garmentName: 'Kurta', quantity: 2, unitPrice: 1200),
          ],
        ),
      );
      await repository.addLedgerEntry(
        entryType: 'expense',
        category: 'supplies',
        amount: 450,
        note: 'Buttons & thread',
        entryDate: DateTime(2026, 12, 12),
      );

      final file = await ExcelExportService().exportMonth(
        month: DateTime(2026, 12),
        ledgerEntries: await repository.watchLedgerEntries().first,
        orders: await repository.watchOrders().first,
        outputDirectory: outputDirectory,
      );

      expect(file.path, endsWith('.xlsx'));
      final archive = ZipDecoder().decodeBytes(await file.readAsBytes());
      expect(
        archive.files.map((entry) => entry.name),
        containsAll([
          '[Content_Types].xml',
          'xl/workbook.xml',
          'xl/worksheets/sheet1.xml',
          'xl/worksheets/sheet2.xml',
        ]),
      );
      final workbook = String.fromCharCodes(
        archive.files
            .singleWhere((entry) => entry.name == 'xl/workbook.xml')
            .content,
      );
      final khataSheet = String.fromCharCodes(
        archive.files
            .singleWhere((entry) => entry.name == 'xl/worksheets/sheet1.xml')
            .content,
      );
      final orderSheet = String.fromCharCodes(
        archive.files
            .singleWhere((entry) => entry.name == 'xl/worksheets/sheet2.xml')
            .content,
      );
      expect(workbook, contains('name="Khata"'));
      expect(workbook, contains('name="Orders"'));
      expect(khataSheet, contains('Buttons &amp; thread'));
      expect(orderSheet, contains('Excel Customer'));
      expect(orderSheet, contains('Kurta x 2'));
    },
  );
}
