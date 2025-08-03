import '../models/scholarship.dart';
import '../models/scholarship_filter.dart';

abstract class IScholarshipRepository {
  Stream<List<Scholarship>> watchAllScholarships();

  Future<List<Scholarship>> getScholarships({
    ScholarshipFilter? filter,
    int limit = 20,
    int offset = 0,
  });

  Future<int> getScholarshipCount();

  Future<List<String>> getAvailableScholarshipIds();
}
