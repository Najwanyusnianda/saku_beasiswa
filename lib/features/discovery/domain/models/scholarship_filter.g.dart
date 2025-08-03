// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scholarship_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScholarshipFilter _$ScholarshipFilterFromJson(Map<String, dynamic> json) =>
    _ScholarshipFilter(
      keyword: json['keyword'] as String?,
      countries: (json['countries'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      degrees: (json['degrees'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      fieldsOfStudy: (json['fieldsOfStudy'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ScholarshipFilterToJson(_ScholarshipFilter instance) =>
    <String, dynamic>{
      'keyword': instance.keyword,
      'countries': instance.countries,
      'degrees': instance.degrees,
      'fieldsOfStudy': instance.fieldsOfStudy,
    };

_QuickFilter _$QuickFilterFromJson(Map<String, dynamic> json) => _QuickFilter(
  id: json['id'] as String,
  label: json['label'] as String,
  emoji: json['emoji'] as String,
  isSelected: json['isSelected'] as bool? ?? false,
  type: $enumDecode(_$QuickFilterTypeEnumMap, json['type']),
  value: json['value'] as String?,
);

Map<String, dynamic> _$QuickFilterToJson(_QuickFilter instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'emoji': instance.emoji,
      'isSelected': instance.isSelected,
      'type': _$QuickFilterTypeEnumMap[instance.type]!,
      'value': instance.value,
    };

const _$QuickFilterTypeEnumMap = {
  QuickFilterType.all: 'all',
  QuickFilterType.educationLevel: 'education_level',
  QuickFilterType.country: 'country',
  QuickFilterType.subject: 'subject',
  QuickFilterType.funding: 'funding',
  QuickFilterType.deadline: 'deadline',
};
