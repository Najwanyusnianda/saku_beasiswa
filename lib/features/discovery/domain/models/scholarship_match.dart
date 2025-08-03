import 'package:freezed_annotation/freezed_annotation.dart';

part 'scholarship_match.freezed.dart';

/// Represents a scholarship with its calculated match score and metadata
/// This is what powers the "⭐ 94% Match" display in your card design
@freezed
abstract class ScholarshipMatch with _$ScholarshipMatch {
  const factory ScholarshipMatch({
    required String scholarshipId,
    required double matchScore, // 0.0 to 1.0 (displayed as percentage)
    required List<MatchReason> matchReasons,
    required bool isSaved,
    @Default(false) bool isInApplicationPlan,
    DateTime? lastViewed,
    DateTime? savedAt,
  }) = _ScholarshipMatch;
}

/// Explains why a scholarship matched the user's profile
/// Used for detailed match breakdown and "Why this matches you" sections
@freezed
abstract class MatchReason with _$MatchReason {
  const factory MatchReason({
    required MatchCriteria criteria,
    required String description,
    required double
    weight, // How much this reason contributes to the overall score
    required double score, // 0.0 to 1.0 for this specific criterion
  }) = _MatchReason;
}

/// Different criteria used for matching scholarships to user profiles
enum MatchCriteria {
  @JsonValue('education_level')
  educationLevel,
  @JsonValue('field_of_study')
  fieldOfStudy,
  @JsonValue('target_country')
  targetCountry,
  @JsonValue('gpa_requirement')
  gpaRequirement,
  @JsonValue('language_proficiency')
  languageProficiency,
  @JsonValue('funding_type')
  fundingType,
  @JsonValue('application_deadline')
  applicationDeadline,
  @JsonValue('age_requirement')
  ageRequirement,
  @JsonValue('nationality')
  nationality,
  @JsonValue('work_experience')
  workExperience,
}
