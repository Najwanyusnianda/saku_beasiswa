import 'package:drift/drift.dart';

import '../../../../core/db/database.dart';
import '../../../../core/db/tables/join_tables.dart';
import '../../../../core/db/tables/lookup_tables.dart';
import '../../../../core/db/tables/scholarships_table.dart';
import '../../../../core/db/tables/user_saved_scholarships_table.dart';
import '../../domain/models/scholarship_filter.dart';

part 'scholarship_dao.g.dart';

/// Data Access Object for scholarship operations
/// Handles all database interactions for the discovery feature
@DriftAccessor(tables: [
  Scholarships,
  UserSavedScholarships,
  Countries,
  Degrees,
  Fields,
  ScholarshipCountries,
  ScholarshipDegrees,
  ScholarshipFields,
])
class ScholarshipDao extends DatabaseAccessor<AppDatabase>
    with _$ScholarshipDaoMixin {
  ScholarshipDao(super.db);

  /// Search for scholarships with optional filtering and pagination
  Future<List<Scholarship>> searchScholarships(
    ScholarshipFilter? filter,
    int limit,
    int offset,
  ) async {
    final query = select(scholarships).join([
      leftOuterJoin(scholarshipCountries,
          scholarshipCountries.scholarshipId.equalsExp(scholarships.id)),
      leftOuterJoin(
          countries, countries.id.equalsExp(scholarshipCountries.countryId)),
      leftOuterJoin(scholarshipDegrees,
          scholarshipDegrees.scholarshipId.equalsExp(scholarships.id)),
      leftOuterJoin(
          degrees, degrees.id.equalsExp(scholarshipDegrees.degreeId)),
      leftOuterJoin(scholarshipFields,
          scholarshipFields.scholarshipId.equalsExp(scholarships.id)),
      leftOuterJoin(fields, fields.id.equalsExp(scholarshipFields.fieldId)),
    ]);

    if (filter != null) {
      if (filter.keyword != null && filter.keyword!.isNotEmpty) {
        query.where(scholarships.title.like('%${filter.keyword}%'));
      }
      if (filter.countries != null && filter.countries!.isNotEmpty) {
        query.where(countries.name.isIn(filter.countries!));
      }
      if (filter.degrees != null && filter.degrees!.isNotEmpty) {
        query.where(degrees.name.isIn(filter.degrees!));
      }
      if (filter.fieldsOfStudy != null && filter.fieldsOfStudy!.isNotEmpty) {
        query.where(fields.name.isIn(filter.fieldsOfStudy!));
      }
    }

    query
      ..limit(limit, offset: offset)
      ..groupBy([scholarships.id]);

    final rows = await query.get();
    return rows.map((row) => row.readTable(scholarships)).toList();
  }

  /// Get a single scholarship by ID
  Future<Scholarship?> getScholarshipById(int id) {
    return (select(
      scholarships,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  /// Get a single scholarship by JSON ID
  Future<Scholarship?> getScholarshipByJsonId(String jsonId) {
    return (select(
      scholarships,
    )..where((tbl) => tbl.jsonId.equals(jsonId))).getSingleOrNull();
  }

  /// Watch saved scholarships for a user
  Stream<List<Scholarship>> watchSavedScholarships(int userId) {
    final query = select(scholarships).join([
      innerJoin(
        userSavedScholarships,
        userSavedScholarships.scholarshipId.equalsExp(scholarships.id),
      ),
    ])..where(userSavedScholarships.userId.equals(userId));

    return query.watch().map((rows) {
      return rows.map((row) => row.readTable(scholarships)).toList();
    });
  }

  /// Watch saved scholarship JSON IDs for a user
  Stream<List<String>> watchSavedScholarshipIds(int userId) {
    final query = select(userSavedScholarships).join([
      innerJoin(scholarships, scholarships.id.equalsExp(userSavedScholarships.scholarshipId))
    ])
      ..where(userSavedScholarships.userId.equals(userId))
      ..addColumns([scholarships.jsonId]);
    
    return query.watch().map((rows) {
      return rows.map((row) => row.read(scholarships.jsonId)!).toList();
    });
  }

  /// Get saved scholarships by their JSON IDs
  Future<List<Scholarship>> getSavedScholarships(List<String> jsonIds) {
    return (select(scholarships)..where((tbl) => tbl.jsonId.isIn(jsonIds))).get();
  }

  /// Save a scholarship for later
  Future<void> saveScholarship(int userId, int scholarshipId) {
    return into(userSavedScholarships).insert(
      UserSavedScholarshipsCompanion.insert(
        userId: userId,
        scholarshipId: scholarshipId,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Remove a saved scholarship
  Future<void> unsaveScholarship(int userId, int scholarshipId) {
    return (delete(userSavedScholarships)
          ..where(
            (tbl) =>
                tbl.userId.equals(userId) &
                tbl.scholarshipId.equals(scholarshipId),
          ))
        .go();
  }

  /// Check if a scholarship is saved
  Future<bool> isScholarshipSaved(int userId, int scholarshipId) async {
    final result =
        await (select(userSavedScholarships)
              ..where(
                (tbl) =>
                    tbl.userId.equals(userId) &
                    tbl.scholarshipId.equals(scholarshipId),
              ))
            .getSingleOrNull();
    return result != null;
  }

  // ============================================================================
  // Seeding specific methods
  // ============================================================================

  /// Get total count of scholarships in the DB.
  Future<int> getScholarshipsCount() async {
    final countExpression = scholarships.id.count();
    final query = select(scholarships)..addColumns([countExpression]);
    final result = await query.getSingle();
    return result.read(countExpression) ?? 0;
  }

  /// Inserts a scholarship and returns the created data object.
  Future<Scholarship> insertScholarship(
      ScholarshipsCompanion scholarship) {
    return into(scholarships).insertReturning(scholarship);
  }

  /// Finds a country by name, or creates a new one if it doesn't exist.
  Future<Country> getOrCreateCountry(String name) async {
    final query = select(countries)..where((tbl) => tbl.name.equals(name));
    final existing = await query.getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final companion = CountriesCompanion.insert(name: name);
    return await into(countries).insertReturning(companion);
  }

  /// Finds a degree by name, or creates a new one if it doesn't exist.
  Future<Degree> getOrCreateDegree(String name) async {
    final query = select(degrees)..where((tbl) => tbl.name.equals(name));
    final existing = await query.getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final companion = DegreesCompanion.insert(name: name);
    return await into(degrees).insertReturning(companion);
  }

  /// Finds a field of study by name, or creates a new one if it doesn't exist.
  Future<Field> getOrCreateField(String name) async {
    final query = select(fields)..where((tbl) => tbl.name.equals(name));
    final existing = await query.getSingleOrNull();
    if (existing != null) {
      return existing;
    }
    final companion = FieldsCompanion.insert(name: name);
    return await into(fields).insertReturning(companion);
  }

  /// Creates a link between a scholarship and a country.
  Future<void> linkScholarshipToCountry(int scholarshipId, int countryId) {
    final companion = ScholarshipCountriesCompanion.insert(
      scholarshipId: scholarshipId,
      countryId: countryId,
    );
    return into(scholarshipCountries)
        .insert(companion, mode: InsertMode.insertOrIgnore);
  }

  /// Creates a link between a scholarship and a degree.
  Future<void> linkScholarshipToDegree(int scholarshipId, int degreeId) {
    final companion = ScholarshipDegreesCompanion.insert(
      scholarshipId: scholarshipId,
      degreeId: degreeId,
    );
    return into(scholarshipDegrees)
        .insert(companion, mode: InsertMode.insertOrIgnore);
  }

  /// Creates a link between a scholarship and a field of study.
  Future<void> linkScholarshipToField(int scholarshipId, int fieldId) {
    final companion = ScholarshipFieldsCompanion.insert(
      scholarshipId: scholarshipId,
      fieldId: fieldId,
    );
    return into(scholarshipFields)
        .insert(companion, mode: InsertMode.insertOrIgnore);
  }

  /// Watch all scholarships (useful for real-time updates)
  Stream<List<Scholarship>> watchAllScholarships() {
    return select(scholarships).watch();
  }
}
