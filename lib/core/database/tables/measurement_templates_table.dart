import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

class MeasurementTemplates extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get garmentName => text()();
  TextColumn get gender => text()();
  TextColumn get fieldsJson => text()();
  TextColumn get styleOptionsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isBuiltIn => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
