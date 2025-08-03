// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scholarship_card_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScholarshipCardData _$ScholarshipCardDataFromJson(Map<String, dynamic> json) =>
    _ScholarshipCardData(
      id: json['id'] as String,
      title: json['title'] as String,
      provider: json['provider'] as String,
      providerCountry: json['providerCountry'] as String,
      countryFlag: json['countryFlag'] as String,
      fundingType: json['fundingType'] as String,
      fundingAmount: json['fundingAmount'] as String,
      degreeLevel: json['degreeLevel'] as String,
      applicationDeadline: DateTime.parse(
        json['applicationDeadline'] as String,
      ),
      logoUrl: json['logoUrl'] as String,
      quickTags: (json['quickTags'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      matchScore: (json['matchScore'] as num).toDouble(),
      isSaved: json['isSaved'] as bool,
      scholarshipEmoji: json['scholarshipEmoji'] as String,
    );

Map<String, dynamic> _$ScholarshipCardDataToJson(
  _ScholarshipCardData instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'provider': instance.provider,
  'providerCountry': instance.providerCountry,
  'countryFlag': instance.countryFlag,
  'fundingType': instance.fundingType,
  'fundingAmount': instance.fundingAmount,
  'degreeLevel': instance.degreeLevel,
  'applicationDeadline': instance.applicationDeadline.toIso8601String(),
  'logoUrl': instance.logoUrl,
  'quickTags': instance.quickTags,
  'matchScore': instance.matchScore,
  'isSaved': instance.isSaved,
  'scholarshipEmoji': instance.scholarshipEmoji,
};
