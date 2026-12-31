import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class InventoryItems extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get name => text()();
  TextColumn get category => text()();
  RealColumn get stockQty => real().withDefault(const Constant(0))();
  TextColumn get unit => text().withDefault(const Constant('piece'))();
  RealColumn get costPrice => real().withDefault(const Constant(0))();
  RealColumn get salePrice => real().withDefault(const Constant(0))();
  RealColumn get lowStockThreshold => real().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
