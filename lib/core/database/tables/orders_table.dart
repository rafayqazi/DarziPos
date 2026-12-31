import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'customers_table.dart';

class Orders extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get orderNumber => text()();
  TextColumn get customerId => text().references(Customers, #id)();
  TextColumn get orderType => text().withDefault(const Constant('single'))();
  DateTimeColumn get bookingDate => dateTime()();
  DateTimeColumn get trialDate => dateTime().nullable()();
  DateTimeColumn get dueDate => dateTime()();
  BoolColumn get isUrgent => boolean().withDefault(const Constant(false))();
  BoolColumn get isHomePickup => boolean().withDefault(const Constant(false))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  RealColumn get subtotal => real().withDefault(const Constant(0))();
  RealColumn get discount => real().withDefault(const Constant(0))();
  RealColumn get totalAmount => real().withDefault(const Constant(0))();
  RealColumn get paidAmount => real().withDefault(const Constant(0))();
  RealColumn get balanceDue => real().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
