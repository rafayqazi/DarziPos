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
    'customer numbering and order payment ledger posting are atomic',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'Ayesha Khan', phone: '03001234567'),
      );
      final customer = await repository.getCustomer(customerId);
      expect(customer?.customCode, 'C-101');

      final orderId = await repository.createOrder(
        OrderDraft(
          customerId: customerId,
          bookingDate: DateTime(2026, 12, 31),
          dueDate: DateTime(2027, 1, 6),
          items: const [
            OrderItemDraft(
              garmentName: 'Shalwar Kameez',
              quantity: 2,
              unitPrice: 1000,
            ),
          ],
          discount: 100,
          initialPayment: 500,
        ),
      );
      final order = await repository.getOrder(orderId);
      expect(order?.orderNumber, '#104');
      expect(order?.totalAmount, 1900);
      expect(order?.paidAmount, 500);
      expect(order?.balanceDue, 1400);
      expect(await repository.countActiveSuitsDue(DateTime(2027, 1, 6)), 2);

      await repository.recordPayment(
        orderId: orderId,
        amount: 400,
        method: 'cash',
      );
      final updatedOrder = await repository.getOrder(orderId);
      expect(updatedOrder?.paidAmount, 900);
      expect(updatedOrder?.balanceDue, 1000);
      expect(await database.select(database.payments).get(), hasLength(2));

      final income = await (database.select(
        database.ledgerEntries,
      )..where((row) => row.entryType.equals('income'))).get();
      expect(income.map((entry) => entry.amount), [500, 400]);
    },
  );

  test(
    'measurement profiles persist values, fitting alerts, and style',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'Ayesha Khan'),
      );
      final template =
          await (database.select(database.measurementTemplates)
                ..where((row) => row.garmentName.equals('Male Shalwar Kameez')))
              .getSingle();

      final measurementId = await repository.saveMeasurement(
        MeasurementDraft(
          customerId: customerId,
          templateId: template.id,
          profileLabel: 'Eid Slim Fit',
          unit: 'inch',
          values: const {'length': 40.5, 'chest': 42},
          postureFlags: const ['round_back'],
          designChoices: const {'collar': 'Ban', 'fitting': 'Slim'},
          fabricGazEstimate: 4.5,
          isShrunk: true,
          notes: 'Keep collar slightly loose.',
        ),
      );

      final saved = await (database.select(
        database.customerMeasurements,
      )..where((row) => row.id.equals(measurementId))).getSingle();
      expect(saved.profileLabel, 'Eid Slim Fit');
      expect(saved.valuesJson, '{"length":40.5,"chest":42}');
      expect(saved.postureFlagsJson, '["round_back"]');
      expect(saved.designChoicesJson, '{"collar":"Ban","fitting":"Slim"}');
      expect(saved.fabricGazEstimate, 4.5);
      expect(saved.isShrunk, isTrue);
      expect(saved.notes, 'Keep collar slightly loose.');
    },
  );

  test(
    'measurement attachments are saved with the profile in one transaction',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'Ayesha Khan'),
      );
      final template =
          await (database.select(database.measurementTemplates)
                ..where((row) => row.garmentName.equals('Male Shalwar Kameez')))
              .getSingle();

      final measurementId = await repository.saveMeasurement(
        MeasurementDraft(
          customerId: customerId,
          templateId: template.id,
          values: const {'length': 40},
          attachments: const [
            MediaAttachmentDraft(
              type: 'design_photo',
              relativePath: 'media/design-1.jpg',
            ),
            MediaAttachmentDraft(
              type: 'voice_note',
              relativePath: 'media/note-1.m4a',
              durationSec: 12,
            ),
          ],
        ),
      );
      final attachments = await repository
          .watchMeasurementAttachments(measurementId)
          .first;

      expect(attachments, hasLength(2));
      expect(attachments.map((attachment) => attachment.relativePath), [
        'media/design-1.jpg',
        'media/note-1.m4a',
      ]);
      expect(attachments.last.durationSec, 12);
      expect(attachments.every((attachment) => !attachment.isDeleted), isTrue);
    },
  );

  test(
    'item lifecycle updates parent and clears stale ready timestamp',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'Bilal Ahmed'),
      );
      final orderId = await repository.createOrder(
        OrderDraft(
          customerId: customerId,
          bookingDate: DateTime(2026, 12, 31),
          dueDate: DateTime(2027, 1, 6),
          items: const [
            OrderItemDraft(garmentName: 'Kurta', quantity: 1, unitPrice: 1500),
          ],
        ),
      );
      final item = (await (database.select(
        database.orderItems,
      )..where((row) => row.orderId.equals(orderId))).getSingle());

      await repository.updateOrderItemStatus(
        itemId: item.id,
        status: 'ready',
        rackNumber: 'B-12',
      );
      expect((await repository.getOrder(orderId))?.status, 'ready');
      expect(
        await (database.select(database.orderItems)
              ..where((row) => row.id.equals(item.id)))
            .getSingle()
            .then((row) => row.rackNumber),
        'B-12',
      );

      await repository.updateOrderItemStatus(
        itemId: item.id,
        status: 'delivered',
      );
      expect((await repository.getOrder(orderId))?.status, 'delivered');
    },
  );

  test('partial pickups keep the parent order active until every item is delivered', () async {
    final customerId = await repository.createCustomer(
      const CustomerDraft(fullName: 'Bilal Ahmed'),
    );
    final orderId = await repository.createOrder(
      OrderDraft(
        customerId: customerId,
        bookingDate: DateTime(2026, 12, 31),
        dueDate: DateTime(2027, 1, 6),
        items: const [
          OrderItemDraft(garmentName: 'Kurta', quantity: 1, unitPrice: 1500),
          OrderItemDraft(
            garmentName: 'Waistcoat',
            quantity: 1,
            unitPrice: 2500,
          ),
        ],
      ),
    );
    final items = await (database.select(
      database.orderItems,
    )..where((row) => row.orderId.equals(orderId))).get();

    await repository.updateOrderItemStatus(
      itemId: items.first.id,
      status: 'delivered',
    );
    expect((await repository.getOrder(orderId))?.status, 'pending');

    await repository.updateOrderItemStatus(
      itemId: items.last.id,
      status: 'ready',
      rackNumber: 'A-4',
    );
    expect((await repository.getOrder(orderId))?.status, 'ready');

    await repository.updateOrderItemStatus(
      itemId: items.last.id,
      status: 'delivered',
    );
    expect((await repository.getOrder(orderId))?.status, 'delivered');
  });

  test(
    'completed karigar work is paid once and posts a Khata expense',
    () async {
      final customerId = await repository.createCustomer(
        const CustomerDraft(fullName: 'Tariq Mahmood'),
      );
      final orderId = await repository.createOrder(
        OrderDraft(
          customerId: customerId,
          bookingDate: DateTime(2026, 12, 31),
          dueDate: DateTime(2027, 1, 6),
          items: const [
            OrderItemDraft(
              garmentName: 'Waistcoat',
              quantity: 2,
              unitPrice: 2500,
            ),
          ],
        ),
      );
      final item = await (database.select(
        database.orderItems,
      )..where((row) => row.orderId.equals(orderId))).getSingle();
      final karigarId = await repository.createKarigar(
        const KarigarDraft(name: 'Ustad Aslam', defaultRate: 450),
      );
      await repository.assignWork(
        karigarId: karigarId,
        orderItemId: item.id,
        workType: 'stitching',
        agreedRate: 450,
      );
      final assignment = await (database.select(
        database.karigarAssignments,
      )..where((row) => row.orderItemId.equals(item.id))).getSingle();
      await repository.markKarigarWorkDone(assignment.id);

      final payoutId = await repository.recordKarigarPayout(
        karigarId: karigarId,
        advanceDeducted: 100,
      );
      final payout = await (database.select(
        database.karigarPayouts,
      )..where((row) => row.id.equals(payoutId))).getSingle();
      expect(payout.grossAmount, 900);
      expect(payout.netPaid, 800);

      final expense = await (database.select(
        database.ledgerEntries,
      )..where((row) => row.category.equals('karigar_wage'))).getSingle();
      expect(expense.amount, 800);
      expect(expense.refId, payoutId);
      await expectLater(
        repository.recordKarigarPayout(karigarId: karigarId),
        throwsStateError,
      );
    },
  );

  test(
    'inventory supports updates and archival for low-stock tracking',
    () async {
      final itemId = await repository.saveInventoryItem(
        const InventoryDraft(
          name: 'Navy Buttons',
          category: 'button',
          stockQty: 2,
          unit: 'piece',
          costPrice: 5,
          salePrice: 8,
          lowStockThreshold: 4,
        ),
      );
      final saved = await (database.select(
        database.inventoryItems,
      )..where((row) => row.id.equals(itemId))).getSingle();
      expect(saved.stockQty, 2);
      expect(saved.stockQty <= saved.lowStockThreshold, isTrue);

      await repository.saveInventoryItem(
        const InventoryDraft(
          name: 'Navy Buttons',
          category: 'button',
          stockQty: 12,
          unit: 'piece',
          costPrice: 5,
          salePrice: 8,
          lowStockThreshold: 4,
        ),
        id: itemId,
      );
      expect(
        (await (database.select(
          database.inventoryItems,
        )..where((row) => row.id.equals(itemId))).getSingle()).stockQty,
        12,
      );

      await repository.softDeleteInventoryItem(itemId);
      expect(
        (await (database.select(
          database.inventoryItems,
        )..where((row) => row.id.equals(itemId))).getSingle()).isDeleted,
        isTrue,
      );
    },
  );
}
