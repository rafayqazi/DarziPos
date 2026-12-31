import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class Customers extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get customCode => text()();
  TextColumn get familyGroupId => text().nullable()();
  TextColumn get fullName => text()();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get homeVisitNotes => text().nullable()();
  TextColumn get habitTag => text().withDefault(const Constant('normal'))();
  TextColumn get gender => text().withDefault(const Constant('male'))();
  DateTimeColumn get lastOrderDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
