import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'customers_table.dart';
import 'measurement_templates_table.dart';

class CustomerMeasurements extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get customerId => text().references(Customers, #id)();
  TextColumn get templateId => text().references(MeasurementTemplates, #id)();
  TextColumn get profileLabel => text().withDefault(const Constant(''))();
  TextColumn get unit => text().withDefault(const Constant('inch'))();
  TextColumn get valuesJson => text().withDefault(const Constant('{}'))();
  TextColumn get postureFlagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get designChoicesJson =>
      text().withDefault(const Constant('{}'))();
  RealColumn get fabricGazEstimate => real().nullable()();
  BoolColumn get isShrunk => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get recordedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
