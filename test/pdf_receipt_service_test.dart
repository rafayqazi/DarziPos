import 'dart:convert';

import 'package:darzipos/core/backup/pdf_receipt_service.dart';
import 'package:darzipos/core/database/app_database.dart';
import 'package:darzipos/core/database/app_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late AppRepository repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = AppRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'receipt PDF is generated with the saved order and shop details',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'PDF Test Customer'),
      );
      await repository.saveShopProfile(
        shopName: 'PDF Test Tailors',
        ownerName: 'Test Owner',
        phone: '03001234567',
        address: '',
        city: 'Lahore',
        slipTerms: 'Bring this slip at delivery.',
      );
      await repository.createOrder(
        OrderDraft(
          customerId: customerId,
          bookingDate: DateTime(2026, 12, 31),
          dueDate: DateTime(2027, 1, 7),
          items: const [
            OrderItemDraft(
              garmentName: 'Shalwar Kameez',
              quantity: 1,
              unitPrice: 2000,
            ),
          ],
          initialPayment: 500,
        ),
      );
      final record = (await repository.watchOrders().first).single;
      final settings = await repository.ensureShopSettings();
      final bytes = await PdfReceiptService().buildReceipt(
        record: record,
        settings: settings,
      );

      expect(utf8.decode(bytes.take(5).toList()), '%PDF-');
      expect(bytes.length, greaterThan(1000));
    },
  );
}
