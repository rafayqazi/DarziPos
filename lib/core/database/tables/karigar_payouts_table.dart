import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'karigars_table.dart';

class KarigarPayouts extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get karigarId => text().references(Karigars, #id)();
  IntColumn get suitsCount => integer().withDefault(const Constant(0))();
  RealColumn get grossAmount => real().withDefault(const Constant(0))();
  RealColumn get advanceDeducted => real().withDefault(const Constant(0))();
  RealColumn get netPaid => real().withDefault(const Constant(0))();
  TextColumn get note => text().nullable()();
  DateTimeColumn get paidAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
