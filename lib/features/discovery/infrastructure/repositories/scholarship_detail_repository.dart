import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/db/database.dart';
import '../../../../core/providers/database_provider.dart';
import '../../domain/models/scholarship.dart' as domain;
import '../../domain/repositories/i_scholarship_detail_repository.dart';
import '../data_sources/scholarship_dao.dart';

part 'scholarship_detail_repository.g.dart';

@Riverpod(keepAlive: true)
IScholarshipDetailRepository scholarshipDetailRepository(
  ScholarshipDetailRepositoryRef ref,
) {
  final dao = ref.watch(appDatabaseProvider).scholarshipDao;
  return ScholarshipDetailRepository(dao);
}

class ScholarshipDetailRepository implements IScholarshipDetailRepository {
  final ScholarshipDao _dao;
  static const String _scholarshipsBasePath = 'assets/scholarships/';

  ScholarshipDetailRepository(this._dao);

  // Cache for performance
  final Map<String, domain.Scholarship> _cachedDetailScholarships = {};

  @override
  Future<domain.Scholarship?> getScholarshipDetail(String scholarshipId) async {
    if (_cachedDetailScholarships.containsKey(scholarshipId)) {
      return _cachedDetailScholarships[scholarshipId];
    }

    final dbScholarship = await _dao.getScholarshipByJsonId(scholarshipId);
    if (dbScholarship != null && dbScholarship.fullData.isNotEmpty) {
      final scholarship = _convertDbToDomainScholarship(dbScholarship);
      _cachedDetailScholarships[scholarshipId] = scholarship;
      return scholarship;
    }

    // Fallback to loading from asset if not in DB or fullData is empty
    final scholarship = await loadExtendedScholarship(scholarshipId);
    if (scholarship != null) {
      _cachedDetailScholarships[scholarshipId] = scholarship;
    }
    
    return scholarship;
  }

  @override
  Future<bool> isCoreScholarship(String scholarshipId) async {
    final dbScholarship = await _dao.getScholarshipByJsonId(scholarshipId);
    return dbScholarship?.isCore ?? false;
  }

  @override
  Future<domain.Scholarship?> loadExtendedScholarship(
    String scholarshipId,
  ) async {
    return await _loadScholarshipFromAsset(scholarshipId);
  }

  @override
  Future<bool> scholarshipExists(String scholarshipId) async {
    // A scholarship exists if it's in the DB or in the assets.
    final dbScholarship = await _dao.getScholarshipByJsonId(scholarshipId);
    if (dbScholarship != null) return true;

    try {
      // Check asset manifest or directly try to load
      final assetPath = '${_scholarshipsBasePath}data/$scholarshipId.json';
      await rootBundle.loadString(assetPath);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<domain.Scholarship?> _loadScholarshipFromAsset(
    String scholarshipId,
  ) async {
    try {
      final assetPath = '${_scholarshipsBasePath}data/$scholarshipId.json';
      final jsonString = await rootBundle.loadString(assetPath);
      final scholarshipJson = json.decode(jsonString) as Map<String, dynamic>;
      return domain.Scholarship.fromJson(scholarshipJson);
    } catch (e) {
      print('Error loading scholarship $scholarshipId from assets: $e');
      return null;
    }
  }

  domain.Scholarship _convertDbToDomainScholarship(
    Scholarship dbScholarship,
  ) {
    if (dbScholarship.fullData.isEmpty) {
      throw Exception('Cannot convert DB scholarship with empty fullData.');
    }
    return domain.Scholarship.fromJson(json.decode(dbScholarship.fullData));
  }
}