import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/models/scholarship.dart';
import '../infrastructure/repositories/scholarship_detail_repository.dart';
import '../infrastructure/repositories/scholarship_repository.dart';
import '../../../core/db/database.dart' as db;

part 'scholarship_detail_notifier.g.dart';

/// Notifier for managing individual scholarship detail state
/// This loads rich scholarship data from database or JSON files
@riverpod
class ScholarshipDetailNotifier extends _$ScholarshipDetailNotifier {
  late final ScholarshipDetailRepository _repository;

  @override
  Future<Scholarship> build(String scholarshipId) async {
    // Create repositories - in a real app, these would be injected
    final database = db.AppDatabase();
    final scholarshipRepository = ScholarshipRepository(database);
    _repository = ScholarshipDetailRepository(scholarshipRepository);
    
    final scholarship = await _repository.getScholarshipDetail(scholarshipId);
    if (scholarship == null) {
      throw Exception('Scholarship not found: $scholarshipId');
    }
    
    return scholarship;
  }

  /// Refresh scholarship details
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final currentScholarshipId = state.value?.id;
      if (currentScholarshipId != null) {
        final scholarship = await _repository.getScholarshipDetail(currentScholarshipId);
        if (scholarship != null) {
          state = AsyncValue.data(scholarship);
        } else {
          state = AsyncValue.error('Scholarship not found', StackTrace.current);
        }
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Check if scholarship exists
  Future<bool> scholarshipExists(String scholarshipId) async {
    return await _repository.scholarshipExists(scholarshipId);
  }
}

/// Provider for getting saved scholarship details
@riverpod
class SavedScholarshipsDetailNotifier
    extends _$SavedScholarshipsDetailNotifier {
  late final ScholarshipDetailRepository _repository;

  @override
  Future<List<Scholarship>> build(List<String> scholarshipIds) async {
    // Create repositories - in a real app, these would be injected
    final database = db.AppDatabase();
    final scholarshipRepository = ScholarshipRepository(database);
    _repository = ScholarshipDetailRepository(scholarshipRepository);
    
    return await _repository.getScholarshipsByIds(scholarshipIds);
  }

  /// Refresh all saved scholarship details
  Future<void> refresh() async {
    if (state.value == null) return;

    state = const AsyncValue.loading();
    try {
      final scholarshipIds = state.value!.map((s) => s.id).toList();
      final scholarships = await _repository.getScholarshipsByIds(
        scholarshipIds,
      );
      state = AsyncValue.data(scholarships);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
