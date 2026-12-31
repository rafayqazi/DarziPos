import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'inventory_items_table.dart';
import 'order_items_table.dart';

class OrderItemAddons extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get orderItemId => text().references(OrderItems, #id)();
  TextColumn get inventoryItemId =>
      text().nullable().references(InventoryItems, #id)();
  TextColumn get label => text()();
  RealColumn get qty => real().withDefault(const Constant(1))();
  RealColumn get unitPrice => real().withDefault(const Constant(0))();
  RealColumn get totalPrice => real().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
