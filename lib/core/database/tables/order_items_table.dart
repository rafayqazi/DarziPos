import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'customers_table.dart';
import 'customer_measurements_table.dart';
import 'orders_table.dart';

class OrderItems extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get orderId => text().references(Orders, #id)();
  TextColumn get customerId => text().references(Customers, #id)();
  TextColumn get measurementId =>
      text().nullable().references(CustomerMeasurements, #id)();
  TextColumn get garmentName => text()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  RealColumn get unitPrice => real().withDefault(const Constant(0))();
  TextColumn get fabricTagCode => text().withDefault(const Constant(''))();
  TextColumn get cutPieceStatus => text().withDefault(const Constant('none'))();
  TextColumn get rackNumber => text().nullable()();
  TextColumn get itemStatus => text().withDefault(const Constant('pending'))();
  TextColumn get alterationNote => text().nullable()();
  DateTimeColumn get readyAt => dateTime().nullable()();
  DateTimeColumn get deliveredAt => dateTime().nullable()();
  TextColumn get specialNotes => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
