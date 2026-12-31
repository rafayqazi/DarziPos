import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'karigar_payouts_table.dart';
import 'karigars_table.dart';
import 'order_items_table.dart';

class KarigarAssignments extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get karigarId => text().references(Karigars, #id)();
  TextColumn get orderItemId => text().references(OrderItems, #id)();
  TextColumn get workType => text()();
  RealColumn get agreedRate => real().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('assigned'))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get payoutId =>
      text().nullable().references(KarigarPayouts, #id)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
