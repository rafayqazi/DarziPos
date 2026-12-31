import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'customers_table.dart';
import 'orders_table.dart';

class Payments extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get orderId => text().references(Orders, #id)();
  TextColumn get customerId => text().references(Customers, #id)();
  RealColumn get amount => real()();
  TextColumn get method => text().withDefault(const Constant('cash'))();
  TextColumn get type => text().withDefault(const Constant('advance'))();
  TextColumn get screenshotPath => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get paidAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
