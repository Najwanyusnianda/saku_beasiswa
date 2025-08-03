/// Data Transfer Object for scholarship filtering
/// This prevents the presentation layer from directly importing domain models
/// Following Clean Architecture: Presentation → Application layer only
class ScholarshipFilterDto {
  final String keyword;
  final List<String> countries;
  final List<String> degrees;
  final List<String> fieldsOfStudy;

  const ScholarshipFilterDto({
    this.keyword = '',
    this.countries = const [],
    this.degrees = const [],
    this.fieldsOfStudy = const [],
  });

  ScholarshipFilterDto copyWith({
    String? keyword,
    List<String>? countries,
    List<String>? degrees,
    List<String>? fieldsOfStudy,
  }) {
    return ScholarshipFilterDto(
      keyword: keyword ?? this.keyword,
      countries: countries ?? this.countries,
      degrees: degrees ?? this.degrees,
      fieldsOfStudy: fieldsOfStudy ?? this.fieldsOfStudy,
    );
  }
}
