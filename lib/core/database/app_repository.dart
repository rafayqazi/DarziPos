import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';

final appRepositoryProvider = Provider<AppRepository>(
  (ref) => AppRepository(ref.watch(appDatabaseProvider)),
);

final shopSettingsProvider = StreamProvider<ShopSetting?>(
  (ref) => ref.watch(appRepositoryProvider).watchShopSettings(),
);

final customersProvider = StreamProvider<List<CustomerSummary>>(
  (ref) => ref.watch(appRepositoryProvider).watchCustomerSummaries(),
);

final measurementTemplatesProvider = StreamProvider<List<MeasurementTemplate>>(
  (ref) => ref.watch(appRepositoryProvider).watchMeasurementTemplates(),
);

final latestMeasurementProvider =
    FutureProvider.family<CustomerMeasurement?, String>(
      (ref, customerId) =>
          ref.watch(appRepositoryProvider).latestMeasurement(customerId),
    );

final ordersProvider = StreamProvider<List<OrderRecord>>(
  (ref) => ref.watch(appRepositoryProvider).watchOrders(),
);

final orderItemsProvider = StreamProvider.family<List<OrderItem>, String>(
  (ref, orderId) => ref.watch(appRepositoryProvider).watchOrderItems(orderId),
);

final karigarsProvider = StreamProvider<List<Karigar>>(
  (ref) => ref.watch(appRepositoryProvider).watchKarigars(),
);

final karigarAssignmentsProvider =
    StreamProvider.family<List<KarigarAssignmentRecord>, String>(
      (ref, karigarId) =>
          ref.watch(appRepositoryProvider).watchKarigarAssignments(karigarId),
    );

final inventoryItemsProvider = StreamProvider<List<InventoryItem>>(
  (ref) => ref.watch(appRepositoryProvider).watchInventoryItems(),
);

final ledgerEntriesProvider = StreamProvider<List<LedgerEntry>>(
  (ref) => ref.watch(appRepositoryProvider).watchLedgerEntries(),
);

final measurementAttachmentsProvider =
    StreamProvider.family<List<MediaAttachment>, String>(
      (ref, measurementId) => ref
          .watch(appRepositoryProvider)
          .watchMeasurementAttachments(measurementId),
    );

class AppRepository {
  AppRepository(this.db);

  final AppDatabase db;
  static const _uuid = Uuid();

  Future<ShopSetting> ensureShopSettings() async {
    final existing = await _activeSettings();
    if (existing != null) return existing;
    final id = _uuid.v4();
    await db
        .into(db.shopSettings)
        .insert(ShopSettingsCompanion.insert(id: Value(id)));
    return (await (db.select(
      db.shopSettings,
    )..where((row) => row.id.equals(id))).getSingle());
  }

  Stream<ShopSetting?> watchShopSettings() => (db.select(
    db.shopSettings,
  )..where((row) => row.isDeleted.equals(false))).watchSingleOrNull();

  Future<void> saveShopProfile({
    required String shopName,
    required String ownerName,
    required String phone,
    required String address,
    required String city,
    String? slipTerms,
    int? dailySuitLimit,
  }) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        shopName: Value(shopName.trim()),
        ownerName: Value(ownerName.trim()),
        phone: Value(phone.trim()),
        address: Value(address.trim()),
        city: Value(city.trim()),
        slipTerms: slipTerms == null
            ? const Value.absent()
            : Value(slipTerms.trim()),
        dailySuitLimit: dailySuitLimit == null
            ? const Value.absent()
            : Value(dailySuitLimit),
        onboardingDone: const Value(true),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> registerLocalAccount({
    required String shopName,
    required String ownerName,
    required String phone,
    required String city,
    required String passwordHash,
  }) async {
    final settings = await ensureShopSettings();
    if (settings.authPasswordHash != null) {
      throw StateError('A local account is already registered.');
    }
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        shopName: Value(shopName.trim()),
        ownerName: Value(ownerName.trim()),
        phone: Value(phone.trim()),
        city: Value(city.trim()),
        authPasswordHash: Value(passwordHash),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteStoreData({Directory? documentsDirectory}) async {
    final appDocumentsDirectory =
        documentsDirectory ?? await getApplicationDocumentsDirectory();
    final mediaDirectory = Directory(
      p.join(appDocumentsDirectory.path, 'media'),
    );
    if (await mediaDirectory.exists()) {
      await mediaDirectory.delete(recursive: true);
    }
    await db.clearStoreData();
  }

  Future<void> setAppPinHash(String? pinHash) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        appPinHash: Value(pinHash),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> setLanguage(String language) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        language: Value(language),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> setDefaultUnit(String unit) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        unitDefault: Value(unit),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> setSlipTerms(String terms) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        slipTerms: Value(terms.trim()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> setPrivacyPinHash(String? pinHash) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        profitPinHash: Value(pinHash),
        pinEnabled: Value(pinHash != null),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> setPrinter({
    required String? macAddress,
    required int paperWidth,
  }) async {
    if (paperWidth != 58 && paperWidth != 80) {
      throw ArgumentError.value(paperWidth, 'paperWidth', 'Use 58 or 80.');
    }
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        printerMac: Value(macAddress),
        printerPaperWidth: Value(paperWidth),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> setLastBackupAt(DateTime time) async {
    final settings = await ensureShopSettings();
    await (db.update(
      db.shopSettings,
    )..where((row) => row.id.equals(settings.id))).write(
      ShopSettingsCompanion(
        lastBackupAt: Value(time),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<Customer>> watchCustomers({
    String search = '',
    String? habitTag,
    String? gender,
    DateTime? inactiveBefore,
  }) {
    final query = db.select(db.customers)
      ..where((row) {
        Expression<bool> condition = row.isDeleted.equals(false);
        final value = search.trim();
        if (value.isNotEmpty) {
          final pattern =
              '%${value.replaceAll('%', r'\%').replaceAll('_', r'\_')}%';
          condition =
              condition &
              (row.fullName.like(pattern) |
                  row.phone.like(pattern) |
                  row.customCode.like(pattern));
        }
        if (habitTag != null) {
          condition = condition & row.habitTag.equals(habitTag);
        }
        if (gender != null) {
          condition = condition & row.gender.equals(gender);
        }
        if (inactiveBefore != null) {
          condition =
              condition &
              (row.lastOrderDate.isNull() |
                  row.lastOrderDate.isSmallerThanValue(inactiveBefore));
        }
        return condition;
      })
      ..orderBy([(row) => OrderingTerm(expression: row.fullName)]);
    return query.watch();
  }

  Stream<List<CustomerSummary>> watchCustomerSummaries() {
    final query =
        db.select(db.customers).join([
            leftOuterJoin(
              db.orders,
              db.customers.id.equalsExp(db.orders.customerId) &
                  db.orders.isDeleted.equals(false),
            ),
          ])
          ..where(db.customers.isDeleted.equals(false))
          ..orderBy([OrderingTerm(expression: db.customers.fullName)]);
    return query.watch().map((rows) {
      final summaries = <String, CustomerSummary>{};
      for (final row in rows) {
        final customer = row.readTable(db.customers);
        final order = row.readTableOrNull(db.orders);
        final current = summaries[customer.id];
        summaries[customer.id] = CustomerSummary(
          customer: customer,
          balanceDue:
              (current?.balanceDue ?? 0) +
              (order != null && order.status != 'cancelled'
                  ? order.balanceDue
                  : 0),
        );
      }
      return summaries.values.toList(growable: false);
    });
  }

  Future<Customer?> getCustomer(String id) =>
      (db.select(db.customers)
            ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
          .getSingleOrNull();

  Future<String> createCustomer(CustomerDraft draft) async {
    if (draft.fullName.trim().isEmpty) {
      throw ArgumentError.value(
        draft.fullName,
        'fullName',
        'Name is required.',
      );
    }
    return db.transaction(() async {
      final settings = await _ensureSettingsInTransaction();
      final id = _uuid.v4();
      final now = DateTime.now();
      await db
          .into(db.customers)
          .insert(
            CustomersCompanion.insert(
              id: Value(id),
              updatedAt: Value(now),
              customCode: 'C-${settings.nextCustomerNumber}',
              familyGroupId: Value(draft.familyGroupId),
              fullName: draft.fullName.trim(),
              phone: Value(draft.phone.trim()),
              address: Value(draft.address.trim()),
              homeVisitNotes: Value(draft.homeVisitNotes),
              habitTag: Value(draft.habitTag),
              gender: Value(draft.gender),
              notes: Value(draft.notes),
            ),
          );
      await (db.update(
        db.shopSettings,
      )..where((row) => row.id.equals(settings.id))).write(
        ShopSettingsCompanion(
          nextCustomerNumber: Value(settings.nextCustomerNumber + 1),
          updatedAt: Value(now),
        ),
      );
      return id;
    });
  }

  Future<void> updateCustomer(String id, CustomerDraft draft) async {
    if (draft.fullName.trim().isEmpty) {
      throw ArgumentError.value(
        draft.fullName,
        'fullName',
        'Name is required.',
      );
    }
    final updated =
        await (db.update(db.customers)
              ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
            .write(
              CustomersCompanion(
                familyGroupId: Value(draft.familyGroupId),
                fullName: Value(draft.fullName.trim()),
                phone: Value(draft.phone.trim()),
                address: Value(draft.address.trim()),
                homeVisitNotes: Value(draft.homeVisitNotes),
                habitTag: Value(draft.habitTag),
                gender: Value(draft.gender),
                notes: Value(draft.notes),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (updated == 0) throw StateError('Customer not found.');
  }

  Future<void> softDeleteCustomer(String id) async {
    final updated =
        await (db.update(db.customers)
              ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
            .write(
              CustomersCompanion(
                isDeleted: const Value(true),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (updated == 0) throw StateError('Customer not found.');
  }

  Stream<List<MeasurementTemplate>> watchMeasurementTemplates() =>
      (db.select(db.measurementTemplates)
            ..where((row) => row.isDeleted.equals(false))
            ..orderBy([(row) => OrderingTerm(expression: row.garmentName)]))
          .watch();

  Stream<List<CustomerMeasurement>> watchMeasurements(String customerId) =>
      (db.select(db.customerMeasurements)
            ..where(
              (row) =>
                  row.customerId.equals(customerId) &
                  row.isDeleted.equals(false),
            )
            ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
          .watch();

  Future<CustomerMeasurement?> latestMeasurement(String customerId) =>
      (db.select(db.customerMeasurements)
            ..where(
              (row) =>
                  row.customerId.equals(customerId) &
                  row.isDeleted.equals(false),
            )
            ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)])
            ..limit(1))
          .getSingleOrNull();

  Future<String> saveMeasurement(MeasurementDraft draft) async {
    if (draft.values.isEmpty) {
      throw ArgumentError.value(draft.values, 'values', 'Enter measurements.');
    }
    final id = _uuid.v4();
    final now = DateTime.now();
    await db.transaction(() async {
      await db
          .into(db.customerMeasurements)
          .insert(
            CustomerMeasurementsCompanion.insert(
              id: Value(id),
              updatedAt: Value(now),
              customerId: draft.customerId,
              templateId: draft.templateId,
              profileLabel: Value(draft.profileLabel.trim()),
              unit: Value(draft.unit),
              valuesJson: Value(jsonEncode(draft.values)),
              postureFlagsJson: Value(jsonEncode(draft.postureFlags)),
              designChoicesJson: Value(jsonEncode(draft.designChoices)),
              fabricGazEstimate: Value(draft.fabricGazEstimate),
              isShrunk: Value(draft.isShrunk),
              notes: Value(draft.notes),
              recordedAt: Value(now),
            ),
          );
      if (draft.attachments.isNotEmpty) {
        await db.batch((batch) {
          batch.insertAll(
            db.mediaAttachments,
            draft.attachments.map(
              (attachment) => MediaAttachmentsCompanion.insert(
                measurementId: Value(id),
                type: attachment.type,
                relativePath: attachment.relativePath,
                durationSec: Value(attachment.durationSec),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
            ),
          );
        });
      }
    });
    return id;
  }

  Stream<List<MediaAttachment>> watchMeasurementAttachments(
    String measurementId,
  ) =>
      (db.select(db.mediaAttachments)
            ..where(
              (row) =>
                  row.measurementId.equals(measurementId) &
                  row.isDeleted.equals(false),
            )
            ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]))
          .watch();

  Stream<List<OrderRecord>> watchOrders() {
    final query =
        db.select(db.orders).join([
            innerJoin(
              db.customers,
              db.customers.id.equalsExp(db.orders.customerId),
            ),
            leftOuterJoin(
              db.orderItems,
              db.orderItems.orderId.equalsExp(db.orders.id) &
                  db.orderItems.isDeleted.equals(false),
            ),
          ])
          ..where(
            db.orders.isDeleted.equals(false) &
                db.customers.isDeleted.equals(false),
          )
          ..orderBy([OrderingTerm.desc(db.orders.bookingDate)]);
    return query.watch().map((rows) {
      final grouped =
          <String, ({Order order, Customer customer, List<OrderItem> items})>{};
      for (final row in rows) {
        final order = row.readTable(db.orders);
        final customer = row.readTable(db.customers);
        final item = row.readTableOrNull(db.orderItems);
        final current = grouped[order.id];
        if (current == null) {
          grouped[order.id] = (
            order: order,
            customer: customer,
            items: item == null ? [] : [item],
          );
        } else if (item != null) {
          current.items.add(item);
        }
      }
      return [
        for (final row in grouped.values)
          OrderRecord(
            order: row.order,
            customer: row.customer,
            items: row.items,
          ),
      ];
    });
  }

  Stream<List<OrderItem>> watchOrderItems(String orderId) =>
      (db.select(db.orderItems)
            ..where(
              (row) =>
                  row.orderId.equals(orderId) & row.isDeleted.equals(false),
            )
            ..orderBy([(row) => OrderingTerm.asc(row.fabricTagCode)]))
          .watch();

  Future<Order?> getOrder(String id) =>
      (db.select(db.orders)
            ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
          .getSingleOrNull();

  Future<int> countActiveSuitsDue(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    final query =
        db.select(db.orderItems).join([
          innerJoin(db.orders, db.orders.id.equalsExp(db.orderItems.orderId)),
        ])..where(
          db.orderItems.isDeleted.equals(false) &
              db.orderItems.itemStatus.isNotIn(const ['delivered']) &
              db.orders.isDeleted.equals(false) &
              db.orders.status.isNotIn(const ['cancelled', 'delivered']) &
              db.orders.dueDate.isBiggerOrEqualValue(start) &
              db.orders.dueDate.isSmallerThanValue(end),
        );
    final rows = await query.get();
    return rows.fold<int>(
      0,
      (sum, row) => sum + row.readTable(db.orderItems).quantity,
    );
  }

  Future<String> createOrder(OrderDraft draft) async {
    if (draft.items.isEmpty) {
      throw ArgumentError.value(draft.items, 'items', 'Add at least one item.');
    }
    if (draft.items.any((item) => item.quantity < 1 || item.unitPrice < 0)) {
      throw ArgumentError('Item quantity and price must be valid.');
    }
    final subtotal = draft.items.fold<double>(
      0,
      (sum, item) => sum + item.quantity * item.unitPrice,
    );
    if (draft.discount < 0 || draft.discount > subtotal) {
      throw ArgumentError.value(draft.discount, 'discount');
    }
    final total = subtotal - draft.discount;
    if (draft.initialPayment < 0 || draft.initialPayment > total) {
      throw ArgumentError.value(draft.initialPayment, 'initialPayment');
    }

    return db.transaction(() async {
      final customer = await getCustomer(draft.customerId);
      if (customer == null) throw StateError('Customer not found.');
      final settings = await _ensureSettingsInTransaction();
      final now = DateTime.now();
      final orderId = _uuid.v4();
      final orderNumber = '#${settings.nextOrderNumber}';
      final balance = total - draft.initialPayment;
      await db
          .into(db.orders)
          .insert(
            OrdersCompanion.insert(
              id: Value(orderId),
              updatedAt: Value(now),
              orderNumber: orderNumber,
              customerId: draft.customerId,
              orderType: Value(draft.orderType),
              bookingDate: draft.bookingDate,
              trialDate: Value(draft.trialDate),
              dueDate: draft.dueDate,
              isUrgent: Value(draft.isUrgent),
              isHomePickup: Value(draft.isHomePickup),
              status: const Value('pending'),
              subtotal: Value(subtotal),
              discount: Value(draft.discount),
              totalAmount: Value(total),
              paidAmount: Value(draft.initialPayment),
              balanceDue: Value(balance),
              notes: Value(draft.notes),
            ),
          );
      for (var index = 0; index < draft.items.length; index++) {
        final item = draft.items[index];
        await db
            .into(db.orderItems)
            .insert(
              OrderItemsCompanion.insert(
                id: Value(_uuid.v4()),
                updatedAt: Value(now),
                orderId: orderId,
                customerId: item.customerId ?? draft.customerId,
                measurementId: Value(item.measurementId),
                garmentName: item.garmentName.trim(),
                quantity: Value(item.quantity),
                unitPrice: Value(item.unitPrice),
                fabricTagCode: Value(
                  '#${settings.nextOrderNumber}-${_alpha(index)}',
                ),
                specialNotes: Value(item.notes),
              ),
            );
      }
      if (draft.initialPayment > 0) {
        await _insertPayment(
          orderId: orderId,
          customerId: draft.customerId,
          amount: draft.initialPayment,
          method: draft.paymentMethod,
          type: draft.initialPayment == total ? 'final' : 'advance',
          note: draft.paymentNote,
          paidAt: now,
        );
      }
      await (db.update(
        db.shopSettings,
      )..where((row) => row.id.equals(settings.id))).write(
        ShopSettingsCompanion(
          nextOrderNumber: Value(settings.nextOrderNumber + 1),
          updatedAt: Value(now),
        ),
      );
      await (db.update(
        db.customers,
      )..where((row) => row.id.equals(customer.id))).write(
        CustomersCompanion(
          lastOrderDate: Value(draft.bookingDate),
          updatedAt: Value(now),
        ),
      );
      return orderId;
    });
  }

  Future<void> recordPayment({
    required String orderId,
    required double amount,
    required String method,
    String type = 'partial',
    String? note,
    DateTime? paidAt,
  }) async {
    if (amount <= 0) throw ArgumentError.value(amount, 'amount');
    await db.transaction(() async {
      final order = await getOrder(orderId);
      if (order == null) throw StateError('Order not found.');
      if (amount > order.balanceDue) {
        throw ArgumentError.value(
          amount,
          'amount',
          'Exceeds remaining balance.',
        );
      }
      final now = paidAt ?? DateTime.now();
      await _insertPayment(
        orderId: orderId,
        customerId: order.customerId,
        amount: amount,
        method: method,
        type: type,
        note: note,
        paidAt: now,
      );
      final paid = order.paidAmount + amount;
      await (db.update(
        db.orders,
      )..where((row) => row.id.equals(orderId))).write(
        OrdersCompanion(
          paidAmount: Value(paid),
          balanceDue: Value(order.totalAmount - paid),
          updatedAt: Value(now),
        ),
      );
    });
  }

  Future<void> updateOrderItemStatus({
    required String itemId,
    required String status,
    String? rackNumber,
    String? alterationNote,
  }) async {
    const allowed = {
      'pending',
      'cutting',
      'stitching',
      'trial',
      'ready',
      'alteration',
      'delivered',
    };
    if (!allowed.contains(status)) {
      throw ArgumentError.value(status, 'status');
    }
    await db.transaction(() async {
      final item =
          await (db.select(db.orderItems)..where(
                (row) => row.id.equals(itemId) & row.isDeleted.equals(false),
              ))
              .getSingleOrNull();
      if (item == null) throw StateError('Order item not found.');
      final now = DateTime.now();
      await (db.update(
        db.orderItems,
      )..where((row) => row.id.equals(itemId))).write(
        OrderItemsCompanion(
          itemStatus: Value(status),
          rackNumber: status == 'ready'
              ? Value(rackNumber ?? item.rackNumber)
              : const Value.absent(),
          readyAt: status == 'ready'
              ? Value(item.readyAt ?? now)
              : const Value(null),
          deliveredAt: status == 'delivered' ? Value(now) : const Value(null),
          alterationNote: status == 'alteration'
              ? Value(alterationNote ?? item.alterationNote)
              : const Value.absent(),
          updatedAt: Value(now),
        ),
      );
      await _refreshOrderStatus(item.orderId, now);
    });
  }

  Future<List<OrderItem>> getUnclaimedItems({
    int ageInDays = 30,
    DateTime? now,
  }) {
    final cutoff = (now ?? DateTime.now()).subtract(Duration(days: ageInDays));
    return (db.select(db.orderItems)
          ..where(
            (row) =>
                row.isDeleted.equals(false) &
                row.itemStatus.equals('ready') &
                row.readyAt.isSmallerOrEqualValue(cutoff),
          )
          ..orderBy([(row) => OrderingTerm.asc(row.readyAt)]))
        .get();
  }

  Future<void> addLedgerEntry({
    required String entryType,
    required String category,
    required double amount,
    String? note,
    DateTime? entryDate,
  }) async {
    if (entryType != 'income' && entryType != 'expense') {
      throw ArgumentError.value(entryType, 'entryType');
    }
    if (amount <= 0) throw ArgumentError.value(amount, 'amount');
    await db
        .into(db.ledgerEntries)
        .insert(
          LedgerEntriesCompanion.insert(
            id: Value(_uuid.v4()),
            entryType: entryType,
            category: category,
            amount: amount,
            note: Value(note),
            entryDate: Value(entryDate ?? DateTime.now()),
          ),
        );
  }

  Future<void> softDeleteLedgerEntry(String id) async {
    final changed =
        await (db.update(db.ledgerEntries)
              ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
            .write(
              LedgerEntriesCompanion(
                isDeleted: const Value(true),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (changed == 0) throw StateError('Ledger entry not found.');
  }

  Stream<List<LedgerEntry>> watchLedgerEntries({DateTime? month}) {
    final query = db.select(db.ledgerEntries)
      ..where((row) {
        Expression<bool> condition = row.isDeleted.equals(false);
        if (month != null) {
          final start = DateTime(month.year, month.month);
          final end = DateTime(month.year, month.month + 1);
          condition =
              condition &
              row.entryDate.isBiggerOrEqualValue(start) &
              row.entryDate.isSmallerThanValue(end);
        }
        return condition;
      })
      ..orderBy([(row) => OrderingTerm.desc(row.entryDate)]);
    return query.watch();
  }

  Future<LedgerTotals> getLedgerTotals({DateTime? month}) async {
    var query = db.select(db.ledgerEntries)
      ..where((row) => row.isDeleted.equals(false));
    if (month != null) {
      final start = DateTime(month.year, month.month);
      final end = DateTime(month.year, month.month + 1);
      query.where(
        (row) =>
            row.entryDate.isBiggerOrEqualValue(start) &
            row.entryDate.isSmallerThanValue(end),
      );
    }
    final entries = await query.get();
    var income = 0.0;
    var expense = 0.0;
    for (final entry in entries) {
      if (entry.entryType == 'income') {
        income += entry.amount;
      } else {
        expense += entry.amount;
      }
    }
    return LedgerTotals(income: income, expense: expense);
  }

  Stream<List<Karigar>> watchKarigars({bool activeOnly = true}) {
    final query = db.select(db.karigars)
      ..where((row) {
        var condition = row.isDeleted.equals(false);
        if (activeOnly) condition = condition & row.isActive.equals(true);
        return condition;
      })
      ..orderBy([(row) => OrderingTerm(expression: row.name)]);
    return query.watch();
  }

  Future<String> createKarigar(KarigarDraft draft) async {
    if (draft.name.trim().isEmpty) {
      throw ArgumentError.value(draft.name, 'name', 'Name is required.');
    }
    final id = _uuid.v4();
    await db
        .into(db.karigars)
        .insert(
          KarigarsCompanion.insert(
            id: Value(id),
            name: draft.name.trim(),
            phone: Value(draft.phone.trim()),
            role: Value(draft.role),
            defaultRatePerSuit: Value(draft.defaultRate),
            isActive: const Value(true),
          ),
        );
    return id;
  }

  Future<String> saveKarigar(KarigarDraft draft, {String? id}) async {
    if (id == null) return createKarigar(draft);
    if (draft.name.trim().isEmpty) {
      throw ArgumentError.value(draft.name, 'name', 'Name is required.');
    }
    final changed =
        await (db.update(db.karigars)
              ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
            .write(
              KarigarsCompanion(
                name: Value(draft.name.trim()),
                phone: Value(draft.phone.trim()),
                role: Value(draft.role),
                defaultRatePerSuit: Value(draft.defaultRate),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (changed == 0) throw StateError('Karigar not found.');
    return id;
  }

  Future<void> softDeleteKarigar(String id) async {
    final changed =
        await (db.update(db.karigars)
              ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
            .write(
              KarigarsCompanion(
                isActive: const Value(false),
                isDeleted: const Value(true),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (changed == 0) throw StateError('Karigar not found.');
  }

  Future<void> assignWork({
    required String karigarId,
    required String orderItemId,
    required String workType,
    required double agreedRate,
  }) async {
    if (agreedRate < 0) throw ArgumentError.value(agreedRate, 'agreedRate');
    await db
        .into(db.karigarAssignments)
        .insert(
          KarigarAssignmentsCompanion.insert(
            karigarId: karigarId,
            orderItemId: orderItemId,
            workType: workType,
            agreedRate: Value(agreedRate),
          ),
        );
  }

  Stream<List<KarigarAssignmentRecord>> watchKarigarAssignments(
    String karigarId,
  ) {
    final query =
        db.select(db.karigarAssignments).join([
            innerJoin(
              db.orderItems,
              db.karigarAssignments.orderItemId.equalsExp(db.orderItems.id),
            ),
            innerJoin(db.orders, db.orderItems.orderId.equalsExp(db.orders.id)),
            innerJoin(
              db.customers,
              db.orders.customerId.equalsExp(db.customers.id),
            ),
          ])
          ..where(
            db.karigarAssignments.karigarId.equals(karigarId) &
                db.karigarAssignments.isDeleted.equals(false) &
                db.orderItems.isDeleted.equals(false) &
                db.orders.isDeleted.equals(false),
          )
          ..orderBy([OrderingTerm.desc(db.karigarAssignments.updatedAt)]);
    return query.watch().map(
      (rows) => [
        for (final row in rows)
          KarigarAssignmentRecord(
            assignment: row.readTable(db.karigarAssignments),
            item: row.readTable(db.orderItems),
            order: row.readTable(db.orders),
            customer: row.readTable(db.customers),
          ),
      ],
    );
  }

  Future<void> markKarigarWorkDone(String assignmentId) async {
    final changed =
        await (db.update(db.karigarAssignments)..where(
              (row) =>
                  row.id.equals(assignmentId) &
                  row.isDeleted.equals(false) &
                  row.payoutId.isNull(),
            ))
            .write(
              KarigarAssignmentsCompanion(
                status: const Value('done'),
                completedAt: Value(DateTime.now()),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (changed == 0) {
      throw StateError('Work assignment is missing or already paid.');
    }
  }

  Future<String> recordKarigarPayout({
    required String karigarId,
    double advanceDeducted = 0,
    String? note,
    DateTime? paidAt,
  }) async {
    return db.transaction(() async {
      final assignments =
          await (db.select(db.karigarAssignments)..where(
                (row) =>
                    row.karigarId.equals(karigarId) &
                    row.status.equals('done') &
                    row.payoutId.isNull() &
                    row.isDeleted.equals(false),
              ))
              .get();
      var gross = 0.0;
      var suits = 0;
      for (final assignment in assignments) {
        final item = await (db.select(
          db.orderItems,
        )..where((row) => row.id.equals(assignment.orderItemId))).getSingle();
        gross += assignment.agreedRate * item.quantity;
        suits += item.quantity;
      }
      if (gross <= 0) {
        throw StateError('No completed work is ready for payout.');
      }
      if (advanceDeducted < 0 || advanceDeducted > gross) {
        throw ArgumentError.value(advanceDeducted, 'advanceDeducted');
      }
      final now = paidAt ?? DateTime.now();
      final payoutId = _uuid.v4();
      final net = gross - advanceDeducted;
      await db
          .into(db.karigarPayouts)
          .insert(
            KarigarPayoutsCompanion.insert(
              id: Value(payoutId),
              updatedAt: Value(now),
              karigarId: karigarId,
              suitsCount: Value(suits),
              grossAmount: Value(gross),
              advanceDeducted: Value(advanceDeducted),
              netPaid: Value(net),
              note: Value(note),
              paidAt: Value(now),
            ),
          );
      for (final assignment in assignments) {
        await (db.update(
          db.karigarAssignments,
        )..where((row) => row.id.equals(assignment.id))).write(
          KarigarAssignmentsCompanion(
            payoutId: Value(payoutId),
            updatedAt: Value(now),
          ),
        );
      }
      if (net > 0) {
        await db
            .into(db.ledgerEntries)
            .insert(
              LedgerEntriesCompanion.insert(
                id: Value(_uuid.v4()),
                entryType: 'expense',
                category: 'karigar_wage',
                amount: net,
                note: Value(note ?? 'Karigar payout'),
                refId: Value(payoutId),
                entryDate: Value(now),
              ),
            );
      }
      return payoutId;
    });
  }

  Stream<List<InventoryItem>> watchInventoryItems() =>
      (db.select(db.inventoryItems)
            ..where((row) => row.isDeleted.equals(false))
            ..orderBy([(row) => OrderingTerm(expression: row.name)]))
          .watch();

  Future<String> saveInventoryItem(InventoryDraft draft, {String? id}) async {
    if (draft.name.trim().isEmpty || draft.stockQty < 0) {
      throw ArgumentError(
        'Inventory name and non-negative stock are required.',
      );
    }
    if (id == null) {
      final newId = _uuid.v4();
      await db
          .into(db.inventoryItems)
          .insert(
            InventoryItemsCompanion.insert(
              id: Value(newId),
              name: draft.name.trim(),
              category: draft.category,
              stockQty: Value(draft.stockQty),
              unit: Value(draft.unit),
              costPrice: Value(draft.costPrice),
              salePrice: Value(draft.salePrice),
              lowStockThreshold: Value(draft.lowStockThreshold),
            ),
          );
      return newId;
    }
    final changed =
        await (db.update(db.inventoryItems)
              ..where((row) => row.id.equals(id) & row.isDeleted.equals(false)))
            .write(
              InventoryItemsCompanion(
                name: Value(draft.name.trim()),
                category: Value(draft.category),
                stockQty: Value(draft.stockQty),
                unit: Value(draft.unit),
                costPrice: Value(draft.costPrice),
                salePrice: Value(draft.salePrice),
                lowStockThreshold: Value(draft.lowStockThreshold),
                updatedAt: Value(DateTime.now()),
              ),
            );
    if (changed == 0) throw StateError('Inventory item not found.');
    return id;
  }

  Future<void> softDeleteInventoryItem(String id) async {
    await (db.update(
      db.inventoryItems,
    )..where((row) => row.id.equals(id) & row.isDeleted.equals(false))).write(
      InventoryItemsCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<ShopSetting?> _activeSettings() => (db.select(
    db.shopSettings,
  )..where((row) => row.isDeleted.equals(false))).getSingleOrNull();

  Future<ShopSetting> _ensureSettingsInTransaction() async {
    final existing = await _activeSettings();
    if (existing != null) return existing;
    final id = _uuid.v4();
    await db
        .into(db.shopSettings)
        .insert(ShopSettingsCompanion.insert(id: Value(id)));
    return (await (db.select(
      db.shopSettings,
    )..where((row) => row.id.equals(id))).getSingle());
  }

  Future<void> _insertPayment({
    required String orderId,
    required String customerId,
    required double amount,
    required String method,
    required String type,
    required String? note,
    required DateTime paidAt,
  }) async {
    final paymentId = _uuid.v4();
    await db
        .into(db.payments)
        .insert(
          PaymentsCompanion.insert(
            id: Value(paymentId),
            updatedAt: Value(paidAt),
            orderId: orderId,
            customerId: customerId,
            amount: amount,
            method: Value(method),
            type: Value(type),
            note: Value(note),
            paidAt: Value(paidAt),
          ),
        );
    await db
        .into(db.ledgerEntries)
        .insert(
          LedgerEntriesCompanion.insert(
            id: Value(_uuid.v4()),
            updatedAt: Value(paidAt),
            entryType: 'income',
            category: 'order_payment',
            amount: amount,
            note: Value(note ?? '$type payment'),
            refId: Value(paymentId),
            entryDate: Value(paidAt),
          ),
        );
  }

  Future<void> _refreshOrderStatus(String orderId, DateTime now) async {
    final items =
        await (db.select(db.orderItems)..where(
              (row) =>
                  row.orderId.equals(orderId) & row.isDeleted.equals(false),
            ))
            .get();
    if (items.isEmpty) return;
    final statuses = items.map((item) => item.itemStatus).toSet();
    final nextStatus = statuses.length == 1 && statuses.contains('delivered')
        ? 'delivered'
        : const [
            'alteration',
            'trial',
            'ready',
            'stitching',
            'cutting',
            'pending',
          ].firstWhere(
            (status) => statuses.contains(status),
            orElse: () => 'pending',
          );
    await (db.update(db.orders)..where((row) => row.id.equals(orderId))).write(
      OrdersCompanion(status: Value(nextStatus), updatedAt: Value(now)),
    );
  }

  String _alpha(int index) {
    var value = index + 1;
    var label = '';
    while (value > 0) {
      value--;
      label = String.fromCharCode(65 + value % 26) + label;
      value ~/= 26;
    }
    return label;
  }
}

class CustomerDraft {
  const CustomerDraft({
    required this.fullName,
    this.phone = '',
    this.address = '',
    this.familyGroupId,
    this.homeVisitNotes,
    this.habitTag = 'normal',
    this.gender = 'male',
    this.notes,
  });

  final String fullName;
  final String phone;
  final String address;
  final String? familyGroupId;
  final String? homeVisitNotes;
  final String habitTag;
  final String gender;
  final String? notes;
}

class MeasurementDraft {
  const MeasurementDraft({
    required this.customerId,
    required this.templateId,
    required this.values,
    this.profileLabel = '',
    this.unit = 'inch',
    this.postureFlags = const [],
    this.designChoices = const {},
    this.fabricGazEstimate,
    this.isShrunk = false,
    this.notes,
    this.attachments = const [],
  });

  final String customerId;
  final String templateId;
  final Map<String, Object?> values;
  final String profileLabel;
  final String unit;
  final List<String> postureFlags;
  final Map<String, Object?> designChoices;
  final double? fabricGazEstimate;
  final bool isShrunk;
  final String? notes;
  final List<MediaAttachmentDraft> attachments;
}

class MediaAttachmentDraft {
  const MediaAttachmentDraft({
    required this.type,
    required this.relativePath,
    this.durationSec,
  });

  final String type;
  final String relativePath;
  final int? durationSec;
}

class OrderDraft {
  const OrderDraft({
    required this.customerId,
    required this.bookingDate,
    required this.dueDate,
    required this.items,
    this.trialDate,
    this.isUrgent = false,
    this.isHomePickup = false,
    this.orderType = 'single',
    this.discount = 0,
    this.initialPayment = 0,
    this.paymentMethod = 'cash',
    this.paymentNote,
    this.notes,
  });

  final String customerId;
  final DateTime bookingDate;
  final DateTime dueDate;
  final DateTime? trialDate;
  final bool isUrgent;
  final bool isHomePickup;
  final String orderType;
  final double discount;
  final double initialPayment;
  final String paymentMethod;
  final String? paymentNote;
  final String? notes;
  final List<OrderItemDraft> items;
}

class OrderItemDraft {
  const OrderItemDraft({
    required this.garmentName,
    required this.quantity,
    required this.unitPrice,
    this.customerId,
    this.measurementId,
    this.notes,
  });

  final String garmentName;
  final int quantity;
  final double unitPrice;
  final String? customerId;
  final String? measurementId;
  final String? notes;
}

class OrderRecord {
  const OrderRecord({
    required this.order,
    required this.customer,
    this.items = const [],
  });

  final Order order;
  final Customer customer;
  final List<OrderItem> items;
}

class CustomerSummary {
  const CustomerSummary({required this.customer, required this.balanceDue});

  final Customer customer;
  final double balanceDue;
}

class KarigarAssignmentRecord {
  const KarigarAssignmentRecord({
    required this.assignment,
    required this.item,
    required this.order,
    required this.customer,
  });

  final KarigarAssignment assignment;
  final OrderItem item;
  final Order order;
  final Customer customer;
}

class LedgerTotals {
  const LedgerTotals({required this.income, required this.expense});

  final double income;
  final double expense;

  double get profit => income - expense;
}

class KarigarDraft {
  const KarigarDraft({
    required this.name,
    this.phone = '',
    this.role = 'all',
    this.defaultRate = 0,
  });

  final String name;
  final String phone;
  final String role;
  final double defaultRate;
}

class InventoryDraft {
  const InventoryDraft({
    required this.name,
    required this.category,
    required this.stockQty,
    this.unit = 'piece',
    this.costPrice = 0,
    this.salePrice = 0,
    this.lowStockThreshold = 0,
  });

  final String name;
  final String category;
  final double stockQty;
  final String unit;
  final double costPrice;
  final double salePrice;
  final double lowStockThreshold;
}
