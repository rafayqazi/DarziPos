import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'customer_measurements_table.dart';
import 'order_items_table.dart';
import 'payments_table.dart';

class MediaAttachments extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get measurementId =>
      text().nullable().references(CustomerMeasurements, #id)();
  TextColumn get orderItemId => text().nullable().references(OrderItems, #id)();
  TextColumn get paymentId => text().nullable().references(Payments, #id)();
  TextColumn get type => text()();
  TextColumn get relativePath => text()();
  IntColumn get durationSec => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
