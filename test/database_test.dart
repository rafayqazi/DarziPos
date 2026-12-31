import 'package:darzipos/core/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('creates the offline schema and seeds built-in templates', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    final templates = await database
        .select(database.measurementTemplates)
        .get();

    expect(templates, hasLength(8));
    expect(
      templates.map((template) => template.garmentName),
      containsAll([
        'Male Shalwar Kameez',
        'Kurta',
        'Waistcoat',
        'Coat',
        'Pant',
        'Shirt',
        'Jubba / Thobe',
        'Ladies Suit',
      ]),
    );
    expect(templates.first.id, matches(RegExp(r'^[0-9a-f-]{36}$')));
    expect(templates.first.isDeleted, isFalse);
    expect(templates.first.isBuiltIn, isTrue);
  });
}
