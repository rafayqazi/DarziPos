import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class LedgerEntries extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get entryType => text()();
  TextColumn get category => text()();
  RealColumn get amount => real()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get entryDate => dateTime().clientDefault(DateTime.now)();
  TextColumn get refId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
