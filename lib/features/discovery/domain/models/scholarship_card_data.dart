import 'package:freezed_annotation/freezed_annotation.dart';

part 'scholarship_card_data.freezed.dart';
part 'scholarship_card_data.g.dart';

@freezed
abstract class ScholarshipCardData with _$ScholarshipCardData {
  const factory ScholarshipCardData({
    required String id,
    required String title,
    required String provider,
    required String providerCountry,
    required String countryFlag,
    required String fundingType,
    required String fundingAmount,
    required String degreeLevel,
    required DateTime applicationDeadline,
    required String logoUrl,
    required List<String> quickTags,
    required double matchScore,
    required bool isSaved,
    required String scholarshipEmoji,
  }) = _ScholarshipCardData;

  factory ScholarshipCardData.fromJson(Map<String, dynamic> json) =>
      _$ScholarshipCardDataFromJson(json);
}
