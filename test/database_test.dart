import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:darzipos/core/database/app_database.dart';
import 'package:darzipos/core/database/app_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('creates the offline schema and seeds built-in templates', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    final templates = await database
        .select(database.measurementTemplates)
        .get();

    expect(templates, hasLength(8));
    expect(
      templates.map((template) => template.garmentName),
      containsAll([
        'Male Shalwar Kameez',
        'Kurta',
        'Waistcoat',
        'Coat',
        'Pant',
        'Shirt',
        'Jubba / Thobe',
        'Ladies Suit',
      ]),
    );
    expect(templates.first.id, matches(RegExp(r'^[0-9a-f-]{36}$')));
    expect(templates.first.isDeleted, isFalse);
    expect(templates.first.isBuiltIn, isTrue);
  });

  test(
    'clears store records and resets settings while restoring templates',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final documentsDirectory = await Directory.systemTemp.createTemp(
        'darzipos-store-data-',
      );
      addTearDown(() => documentsDirectory.delete(recursive: true));
      final mediaDirectory = Directory(
        p.join(documentsDirectory.path, 'media'),
      );
      await mediaDirectory.create();
      final attachment = File(p.join(mediaDirectory.path, 'design.jpg'));
      await attachment.writeAsString('store attachment');

      const customerId = 'customer-to-delete';
      const orderId = 'order-to-delete';
      const itemId = 'item-to-delete';
      const paymentId = 'payment-to-delete';
      final date = DateTime(2026, 12, 1);

      await (database.update(
        database.shopSettings,
      )..where((row) => row.isDeleted.equals(false))).write(
        const ShopSettingsCompanion(
          shopName: Value('Delete Me Tailors'),
          authPasswordHash: Value('password-hash'),
          onboardingDone: Value(true),
        ),
      );
      await database
          .into(database.customers)
          .insert(
            CustomersCompanion.insert(
              id: Value(customerId),
              customCode: 'C-101',
              fullName: 'Customer to delete',
            ),
          );
      await database
          .into(database.orders)
          .insert(
            OrdersCompanion.insert(
              id: const Value(orderId),
              orderNumber: '104',
              customerId: customerId,
              bookingDate: date,
              dueDate: date,
            ),
          );
      await database
          .into(database.orderItems)
          .insert(
            OrderItemsCompanion.insert(
              id: Value(itemId),
              orderId: orderId,
              customerId: customerId,
              garmentName: 'Kurta',
            ),
          );
      await database
          .into(database.payments)
          .insert(
            PaymentsCompanion.insert(
              id: Value(paymentId),
              orderId: orderId,
              customerId: customerId,
              amount: 500,
            ),
          );
      await database
          .into(database.mediaAttachments)
          .insert(
            MediaAttachmentsCompanion.insert(
              type: 'design_photo',
              relativePath: 'media/design.jpg',
            ),
          );
      await database
          .into(database.inventoryItems)
          .insert(
            InventoryItemsCompanion.insert(
              name: 'Buttons',
              category: 'Accessories',
            ),
          );

      await AppRepository(database)
          .deleteStoreData(documentsDirectory: documentsDirectory);

      final settings = await database.select(database.shopSettings).getSingle();
      expect(settings.shopName, isEmpty);
      expect(settings.authPasswordHash, isNull);
      expect(settings.onboardingDone, isFalse);
      expect(await database.select(database.customers).get(), isEmpty);
      expect(await database.select(database.orders).get(), isEmpty);
      expect(await database.select(database.orderItems).get(), isEmpty);
      expect(await database.select(database.payments).get(), isEmpty);
      expect(await database.select(database.mediaAttachments).get(), isEmpty);
      expect(await database.select(database.inventoryItems).get(), isEmpty);
      expect(await attachment.exists(), isFalse);
      expect(
        await database.select(database.measurementTemplates).get(),
        hasLength(8),
      );
    },
  );
}
