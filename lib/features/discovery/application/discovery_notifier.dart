import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/scholarship.dart' as domain;
import '../domain/models/scholarship_filter.dart';
import '../domain/repositories/i_scholarship_repository.dart';
import '../infrastructure/providers/discovery_providers.dart';
import 'dtos/scholarship_card_dto.dart';
import 'dtos/scholarship_filter_dto.dart';

part 'discovery_notifier.g.dart';

/// State for the scholarship discovery screen using DTOs
/// This prevents presentation layer from importing domain models directly
class DiscoveryState {
  const DiscoveryState({
    this.scholarships = const [],
    this.filter = const ScholarshipFilterDto(),
    this.isLoading = false,
    this.hasMore = true,
    this.error,
  });

  final List<ScholarshipCardDto> scholarships;
  final ScholarshipFilterDto filter;
  final bool isLoading;
  final bool hasMore;
  final String? error;

  DiscoveryState copyWith({
    List<ScholarshipCardDto>? scholarships,
    ScholarshipFilterDto? filter,
    bool? isLoading,
    bool? hasMore,
    String? error,
    bool? isSearching,
  }) {
    return DiscoveryState(
      scholarships: scholarships ?? this.scholarships,
      filter: filter ?? this.filter,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }
}

/// Notifier for managing scholarship discovery state
/// This is the main business logic controller for the discovery feature
@riverpod
class DiscoveryNotifier extends _$DiscoveryNotifier {
  @override
  DiscoveryState build() {
    // Load initial data when the provider is first created
    loadScholarships();
    return const DiscoveryState();
  }

  IScholarshipRepository get _repository =>
      ref.read(scholarshipRepositoryProvider);

  ScholarshipFilter _dtoToDomainFilter(ScholarshipFilterDto dto) {
    return ScholarshipFilter(
      keyword: dto.keyword,
      countries: dto.countries,
      degrees: dto.degrees,
      fieldsOfStudy: dto.fieldsOfStudy,
    );
  }

  List<ScholarshipCardDto> _domainToDto(
      List<domain.Scholarship> domainScholarships) {
    return domainScholarships
        .map((s) => ScholarshipCardDto(
              id: s.id,
              title: s.title,
              provider: s.provider,
              providerCountry: s.providerCountry,
              // TODO: Get country flag from a service
              countryFlag: '🏳️',
              fundingType: s.basicInfo.fundingType,
              fundingAmount: s.financialDetails.coverageAmount ?? 'N/A',
              degreeLevel: s.basicInfo.targetDegreeLevels.join(', '),
              applicationDeadline: DateTime.tryParse(s.dates.applicationDeadline) ??
                  DateTime.now().add(const Duration(days: 365)),
              // TODO: Implement match score calculation
              matchScore: 0.0,
              // TODO: Get saved status from UserScholarshipRepository
              isSaved: false,
              quickTags: s.tags,
              subjectAreas: s.basicInfo.targetFields,
              // TODO: Get emoji from a service
              scholarshipEmoji: '🎓',
            ))
        .toList();
  }

  Future<void> loadScholarships() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final domainFilter = _dtoToDomainFilter(state.filter);
      const limit = 20;

      final scholarships = await _repository.getScholarships(
        filter: domainFilter,
        limit: limit,
        offset: 0, // Always load from the beginning
      );

      state = state.copyWith(
        scholarships: _domainToDto(scholarships),
        isLoading: false,
        hasMore: scholarships.length == limit,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load scholarships: $e',
      );
    }
  }

  Future<void> loadMoreScholarships() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true);

    try {
      final domainFilter = _dtoToDomainFilter(state.filter);
      const limit = 20;

      final moreScholarships = await _repository.getScholarships(
        filter: domainFilter,
        limit: limit,
        offset: state.scholarships.length,
      );

      state = state.copyWith(
        scholarships: [...state.scholarships, ..._domainToDto(moreScholarships)],
        isLoading: false,
        hasMore: moreScholarships.length == limit,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load more scholarships: $e',
      );
    }
  }

  Future<void> applyFilter(ScholarshipFilterDto filter) async {
    state = state.copyWith(filter: filter);
    // After updating the filter, reload the scholarships from the start
    await loadScholarships();
  }

  Future<void> searchScholarships(String query) async {
    // Update the filter with the new search query and reload
    state = state.copyWith(filter: state.filter.copyWith(keyword: query));
    await loadScholarships();
  }

  // /// Toggle saved status of a scholarship
  // Future<void> toggleSavedStatus(String scholarshipId) async {
  //   try {
  //     // Find the scholarship in current state
  //     final scholarship = state.scholarships.firstWhere(
  //       (s) => s.id == scholarshipId,
  //       orElse: () => throw Exception('Scholarship not found'),
  //     );

  //     // Toggle in repository (need userId - using 1 for now)
  //     const userId = 1; // TODO: Get from user session
  //     if (scholarship.isSaved) {
  //       await _repository.unsaveScholarship(userId, scholarshipId);
  //     } else {
  //       await _repository.saveScholarship(userId, scholarshipId);
  //     }

  //     // Update local state
  //     final updatedScholarships = state.scholarships.map((scholarship) {
  //       if (scholarship.id == scholarshipId) {
  //         return scholarship.copyWith(isSaved: !scholarship.isSaved);
  //       }
  //       return scholarship;
  //     }).toList();

  //     state = state.copyWith(scholarships: updatedScholarships);
  //   } catch (e) {
  //     state = state.copyWith(error: 'Failed to update saved status: $e');
  //   }
  // }

  void updateSearchQuery(String query) {
    // Just update the filter state, the UI will trigger searchScholarships
    state = state.copyWith(filter: state.filter.copyWith(keyword: query));
  }

  void clearFilters() {
    applyFilter(const ScholarshipFilterDto());
  }

  Future<void> refreshScholarships() async {
    // Reset filter to default and reload
    state = state.copyWith(filter: const ScholarshipFilterDto());
    await loadScholarships();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}
