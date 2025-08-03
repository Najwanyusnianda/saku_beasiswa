import 'dart:convert';
import 'package:flutter/services.dart';
import '../../domain/models/scholarship.dart';

/// Service for loading scholarship data from JSON assets
/// Handles both individual scholarship files and config files
class AssetLoaderService {
  /// Load core scholarship IDs from config
  Future<List<String>> loadCoreScholarshipIds() async {
    try {
      final configJson = await rootBundle.loadString('assets/scholarship/config/core_scholarships.json');
      final config = jsonDecode(configJson);
      return List<String>.from(config['core_scholarship_ids'] ?? []);
    } catch (e) {
      throw Exception('Failed to load core scholarships config: $e');
    }
  }

  /// Load a single scholarship from its JSON file
  Future<Scholarship> loadScholarshipFromAsset(String scholarshipId) async {
    try {
      final jsonString = await rootBundle.loadString('assets/scholarships/data/$scholarshipId.json');
      final json = jsonDecode(jsonString);
      return Scholarship.fromJson(json);
    } catch (e) {
      throw Exception('Failed to load scholarship $scholarshipId: $e');
    }
  }

  /// Load multiple scholarships by their IDs
  Future<List<Scholarship>> loadScholarshipsFromAssets(List<String> scholarshipIds) async {
    final scholarships = <Scholarship>[];
    
    for (final id in scholarshipIds) {
      try {
        final scholarship = await loadScholarshipFromAsset(id);
        scholarships.add(scholarship);
      } catch (e) {
        // Log error but continue with other scholarships
        print('Warning: Failed to load scholarship $id: $e');
      }
    }
    
    return scholarships;
  }

  /// Check if a scholarship asset exists
  Future<bool> scholarshipAssetExists(String scholarshipId) async {
    try {
      await rootBundle.loadString('assets/scholarships/data/$scholarshipId.json');
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Load the scholarships index for extended scholarships
  Future<Map<String, dynamic>> loadScholarshipsIndex() async {
    try {
      final indexJson = await rootBundle.loadString('assets/scholarships/index/scholarships_index.json');
      return jsonDecode(indexJson);
    } catch (e) {
      throw Exception('Failed to load scholarships index: $e');
    }
  }
}
