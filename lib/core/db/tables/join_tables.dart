import 'package:drift/drift.dart';
import 'package:saku_beasiswa/core/db/tables/scholarships_table.dart';
import 'package:saku_beasiswa/core/db/tables/lookup_tables.dart';

class ScholarshipCountries extends Table {
  IntColumn get scholarshipId =>
      integer().references(Scholarships, #id)();
  IntColumn get countryId => integer().references(Countries, #id)();

  @override
  Set<Column> get primaryKey => {scholarshipId, countryId};
}

class ScholarshipDegrees extends Table {
  IntColumn get scholarshipId =>
      integer().references(Scholarships, #id)();
  IntColumn get degreeId => integer().references(Degrees, #id)();

  @override
  Set<Column> get primaryKey => {scholarshipId, degreeId};
}

class ScholarshipFields extends Table {
  IntColumn get scholarshipId =>
      integer().references(Scholarships, #id)();
  IntColumn get fieldId => integer().references(Fields, #id)();

  @override
  Set<Column> get primaryKey => {scholarshipId, fieldId};
}
