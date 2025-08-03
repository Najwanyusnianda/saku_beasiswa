import '../models/scholarship.dart';

abstract class IScholarshipDetailRepository {
  Future<Scholarship?> getScholarshipDetail(String scholarshipId);

  Future<bool> isCoreScholarship(String scholarshipId);

  Future<Scholarship?> loadExtendedScholarship(String scholarshipId);

  Future<bool> scholarshipExists(String scholarshipId);
}
