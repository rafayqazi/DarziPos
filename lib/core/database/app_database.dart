import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../constants/app_constants.dart';
import '../constants/default_templates.dart';
import 'tables/customer_measurements_table.dart';
import 'tables/customers_table.dart';
import 'tables/inventory_items_table.dart';
import 'tables/karigar_assignments_table.dart';
import 'tables/karigar_payouts_table.dart';
import 'tables/karigars_table.dart';
import 'tables/ledger_entries_table.dart';
import 'tables/media_attachments_table.dart';
import 'tables/measurement_templates_table.dart';
import 'tables/order_item_addons_table.dart';
import 'tables/order_items_table.dart';
import 'tables/orders_table.dart';
import 'tables/payments_table.dart';
import 'tables/shop_settings_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ShopSettings,
    Customers,
    MeasurementTemplates,
    CustomerMeasurements,
    MediaAttachments,
    Orders,
    OrderItems,
    OrderItemAddons,
    InventoryItems,
    Payments,
    Karigars,
    KarigarAssignments,
    KarigarPayouts,
    LedgerEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  Future<void>? _closeFuture;

  @override
  int get schemaVersion => AppConstants.schemaVersion;

  @override
  Future<void> close() => _closeFuture ??= super.close();

  Future<void> clearStoreData() async {
    await customStatement('PRAGMA secure_delete = ON');
    await transaction(() async {
      await delete(mediaAttachments).go();
      await delete(karigarAssignments).go();
      await delete(orderItemAddons).go();
      await delete(payments).go();
      await delete(ledgerEntries).go();
      await delete(orderItems).go();
      await delete(customerMeasurements).go();
      await delete(orders).go();
      await delete(karigarPayouts).go();
      await delete(customers).go();
      await delete(karigars).go();
      await delete(inventoryItems).go();
      await delete(measurementTemplates).go();
      await delete(shopSettings).go();
      await _seedBuiltInTemplates();
      await into(shopSettings).insert(const ShopSettingsCompanion());
    });
    await customStatement('VACUUM');
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _seedBuiltInTemplates();
      await into(shopSettings).insert(const ShopSettingsCompanion());
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(shopSettings, shopSettings.authPasswordHash);
        await migrator.addColumn(shopSettings, shopSettings.appPinHash);
      }
    },
  );

  Future<void> _seedBuiltInTemplates() async {
    final companions = builtInTemplates.map((template) {
      final fields = template.fields
          .map(
            (field) => {
              'key': field.key,
              'labelEn': field.labelEn,
              'labelUr': field.labelUr,
              'labelRoman': field.labelRoman,
              'defaultUnit': field.defaultUnit,
            },
          )
          .toList();

      return MeasurementTemplatesCompanion.insert(
        garmentName: template.garmentName,
        gender: template.gender,
        fieldsJson: jsonEncode(fields),
        styleOptionsJson: Value(jsonEncode(_defaultStyleOptions)),
        isBuiltIn: const Value(true),
      );
    }).toList();

    await batch((batch) {
      batch.insertAll(measurementTemplates, companions);
    });
  }
}

const _defaultStyleOptions = [
  {
    'key': 'collar',
    'label': 'Collar',
    'choices': ['Ban', 'Half-Ban', 'Shirt'],
  },
  {
    'key': 'pocket',
    'label': 'Pocket',
    'choices': ['Front', 'Side', 'Double'],
  },
  {
    'key': 'daman',
    'label': 'Daman',
    'choices': ['Round', 'Square'],
  },
  {
    'key': 'fitting',
    'label': 'Fitting',
    'choices': ['Normal', 'Slim', 'Loose'],
  },
];

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final file = File(
      p.join(documentsDirectory.path, AppConstants.databaseFileName),
    );
    return NativeDatabase.createInBackground(file);
  });
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
