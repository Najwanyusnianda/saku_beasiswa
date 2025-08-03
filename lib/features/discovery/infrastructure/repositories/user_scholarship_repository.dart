import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/db/database.dart';
import '../../../../core/providers/database_provider.dart';
import '../../domain/models/scholarship.dart' as domain;
import '../../domain/repositories/i_user_scholarship_repository.dart';
import '../data_sources/scholarship_dao.dart';

part 'user_scholarship_repository.g.dart';

@Riverpod(keepAlive: true)
IUserScholarshipRepository userScholarshipRepository(
  UserScholarshipRepositoryRef ref,
) {
  final dao = ref.watch(appDatabaseProvider).scholarshipDao;
  return UserScholarshipRepository(dao);
}

class UserScholarshipRepository implements IUserScholarshipRepository {
  final ScholarshipDao _dao;

  UserScholarshipRepository(this._dao);

  @override
  Future<void> saveScholarship(int userId, String scholarshipId) async {
    final scholarship = await _dao.getScholarshipByJsonId(scholarshipId);
    if (scholarship != null) {
      await _dao.saveScholarship(userId, scholarship.id);
    }
  }

  @override
  Future<void> unsaveScholarship(int userId, String scholarshipId) async {
    final scholarship = await _dao.getScholarshipByJsonId(scholarshipId);
    if (scholarship != null) {
      await _dao.unsaveScholarship(userId, scholarship.id);
    }
  }

  @override
  Future<bool> isScholarshipSaved(int userId, String scholarshipId) async {
    final scholarship = await _dao.getScholarshipByJsonId(scholarshipId);
    if (scholarship == null) return false;
    return _dao.isScholarshipSaved(userId, scholarship.id);
  }

  @override
  Stream<List<String>> watchSavedScholarshipIds(int userId) {
    return _dao.watchSavedScholarshipIds(userId);
  }

  @override
  Future<List<domain.Scholarship>> getSavedScholarships(int userId) async {
    final dbScholarships = await _dao.getSavedScholarships(userId);
    return dbScholarships.map(_convertDbToDomainScholarship).toList();
  }

  domain.Scholarship _convertDbToDomainScholarship(
    Scholarship dbScholarship,
  ) {
    return domain.Scholarship.fromJson(json.decode(dbScholarship.fullData));
  }
}
