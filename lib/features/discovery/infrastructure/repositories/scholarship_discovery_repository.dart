import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/database_provider.dart';
import '../../domain/models/scholarship_card_data.dart';
import '../../domain/models/scholarship_filter.dart';
import '../../domain/models/scholarship_match.dart';
import '../../domain/repositories/i_scholarship_discovery_repository.dart';
import '../data_sources/scholarship_dao.dart';

part 'scholarship_discovery_repository.g.dart';

@Riverpod(keepAlive: true)
IScholarshipDiscoveryRepository scholarshipDiscoveryRepository(
  ScholarshipDiscoveryRepositoryRef ref,
) {
  final dao = ref.watch(appDatabaseProvider).scholarshipDao;
  return ScholarshipDiscoveryRepository(dao);
}

class ScholarshipDiscoveryRepository implements IScholarshipDiscoveryRepository {
  final ScholarshipDao _dao;

  ScholarshipDiscoveryRepository(this._dao);

  @override
  Stream<List<ScholarshipMatch>> watchScholarshipMatches(
    int userId,
    ScholarshipFilter? filter,
  ) {
    // TODO: Implement real matching algorithm based on user profile
    print('Matching not implemented. Returning empty stream.');
    return Stream.value([]);
  }

  @override
  Stream<List<ScholarshipCardData>> watchTrendingScholarships(int userId) {
    // TODO: Implement real trending algorithm (e.g., based on saves)
    print('Trending not implemented. Returning empty stream.');
    return Stream.value(<ScholarshipCardData>[]);
  }

  @override
  Stream<List<ScholarshipCardData>> watchUpcomingDeadlines(
    int userId,
    int daysAhead,
  ) {
    // TODO: Implement real deadline filtering in DAO
    print('Upcoming deadlines not implemented. Returning empty stream.');
    return Stream.value(<ScholarshipCardData>[]);
  }

  @override
  Future<Map<String, dynamic>> getScholarshipStats() async {
    final totalCount = await _dao.getScholarshipsCount();
    // TODO: Add more detailed stats (e.g., by country, degree)
    return {
      'totalScholarships': totalCount,
      'activeScholarships': totalCount, // Placeholder
      'categories': {},
    };
  }
}

