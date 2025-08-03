import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/db/database.dart';
import '../../../../core/providers/database_provider.dart';
import '../../domain/models/scholarship.dart' as domain;
import '../../domain/models/scholarship_card_data.dart';
import '../../domain/models/scholarship_filter.dart';
import '../../domain/repositories/i_scholarship_repository.dart';
import '../data_sources/scholarship_dao.dart';

part 'scholarship_repository.g.dart';

@Riverpod(keepAlive: true)
IScholarshipRepository scholarshipRepository(ScholarshipRepositoryRef ref) {
  final dao = ref.watch(appDatabaseProvider).scholarshipDao;
  return ScholarshipRepository(dao);
}

class ScholarshipRepository implements IScholarshipRepository {
  final ScholarshipDao _dao;

  ScholarshipRepository(this._dao);

  @override
  Stream<List<domain.Scholarship>> watchAllScholarships() {
    return _dao.watchAllScholarships().map((dbScholarships) {
      return dbScholarships.map(_convertDbToDomainScholarship).toList();
    });
  }

  @override
  Future<List<domain.Scholarship>> getScholarships({
    ScholarshipFilter? filter,
    int limit = 20,
    int offset = 0,
  }) async {
    final dbScholarships = await _dao.searchScholarships(
      filter,
      limit,
      offset,
    );
    return dbScholarships.map(_convertDbToDomainScholarship).toList();
  }

  @override
  Future<int> getScholarshipCount() {
    return _dao.getScholarshipsCount();
  }

  @override
  Future<List<String>> getAvailableScholarshipIds() async {
    // This should ideally fetch from a remote config or a specific asset
    // dedicated to holding just the available IDs.
    // For now, we'll assume the logic of checking the index is valid for this purpose.
    const String scholarshipIndexAsset = 'assets/scholarships/index.json';
    final indexJsonString = await rootBundle.loadString(scholarshipIndexAsset);
    final index = json.decode(indexJsonString) as Map<String, dynamic>;
    return (index['scholarships'] as List).cast<String>();
  }

  // Private Helpers

  domain.Scholarship _convertDbToDomainScholarship(
    Scholarship dbScholarship,
  ) {
    return domain.Scholarship.fromJson(json.decode(dbScholarship.fullData));
  }
}
