import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class ShopSettings extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get shopName => text().withDefault(const Constant(''))();
  TextColumn get ownerName => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get city => text().withDefault(const Constant(''))();
  TextColumn get language => text().withDefault(const Constant('roman_ur'))();
  TextColumn get currency => text().withDefault(const Constant('PKR'))();
  TextColumn get unitDefault => text().withDefault(const Constant('inch'))();
  IntColumn get dailySuitLimit => integer().withDefault(const Constant(15))();
  TextColumn get profitPinHash => text().nullable()();
  TextColumn get authPasswordHash => text().nullable()();
  TextColumn get appPinHash => text().nullable()();
  BoolColumn get pinEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get printerMac => text().nullable()();
  IntColumn get printerPaperWidth =>
      integer().withDefault(const Constant(58))();
  TextColumn get slipTerms => text().withDefault(const Constant(''))();
  IntColumn get nextOrderNumber => integer().withDefault(const Constant(104))();
  IntColumn get nextCustomerNumber =>
      integer().withDefault(const Constant(101))();
  BoolColumn get onboardingDone =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastBackupAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
