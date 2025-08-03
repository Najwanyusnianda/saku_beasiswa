import '../models/scholarship_filter.dart';
import '../models/scholarship_match.dart';

abstract class IScholarshipDiscoveryRepository {
  Stream<List<ScholarshipMatch>> watchScholarshipMatches(
    int userId,
    ScholarshipFilter? filter,
  );

  Stream<List<ScholarshipCardData>> watchTrendingScholarships(int userId);

  Stream<List<ScholarshipCardData>> watchUpcomingDeadlines(
    int userId,
    int daysAhead,
  );

  Future<Map<String, dynamic>> getScholarshipStats();
}
