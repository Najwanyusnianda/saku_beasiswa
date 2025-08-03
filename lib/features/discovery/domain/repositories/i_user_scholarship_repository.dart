import '../models/scholarship.dart';

abstract class IUserScholarshipRepository {
  Future<void> saveScholarship(int userId, String scholarshipId);

  Future<void> unsaveScholarship(int userId, String scholarshipId);

  Future<bool> isScholarshipSaved(int userId, String scholarshipId);

  Stream<List<String>> watchSavedScholarshipIds(int userId);

  Future<List<Scholarship>> getSavedScholarships(int userId);
}
