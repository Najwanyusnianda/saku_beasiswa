// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scholarship_card_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScholarshipCardData {

 String get id; String get title; String get provider; String get providerCountry; String get countryFlag; String get fundingType; String get fundingAmount; String get degreeLevel; DateTime get applicationDeadline; String get logoUrl; List<String> get quickTags; double get matchScore; bool get isSaved; String get scholarshipEmoji;
/// Create a copy of ScholarshipCardData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScholarshipCardDataCopyWith<ScholarshipCardData> get copyWith => _$ScholarshipCardDataCopyWithImpl<ScholarshipCardData>(this as ScholarshipCardData, _$identity);

  /// Serializes this ScholarshipCardData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScholarshipCardData&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerCountry, providerCountry) || other.providerCountry == providerCountry)&&(identical(other.countryFlag, countryFlag) || other.countryFlag == countryFlag)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.fundingAmount, fundingAmount) || other.fundingAmount == fundingAmount)&&(identical(other.degreeLevel, degreeLevel) || other.degreeLevel == degreeLevel)&&(identical(other.applicationDeadline, applicationDeadline) || other.applicationDeadline == applicationDeadline)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&const DeepCollectionEquality().equals(other.quickTags, quickTags)&&(identical(other.matchScore, matchScore) || other.matchScore == matchScore)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.scholarshipEmoji, scholarshipEmoji) || other.scholarshipEmoji == scholarshipEmoji));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,provider,providerCountry,countryFlag,fundingType,fundingAmount,degreeLevel,applicationDeadline,logoUrl,const DeepCollectionEquality().hash(quickTags),matchScore,isSaved,scholarshipEmoji);

@override
String toString() {
  return 'ScholarshipCardData(id: $id, title: $title, provider: $provider, providerCountry: $providerCountry, countryFlag: $countryFlag, fundingType: $fundingType, fundingAmount: $fundingAmount, degreeLevel: $degreeLevel, applicationDeadline: $applicationDeadline, logoUrl: $logoUrl, quickTags: $quickTags, matchScore: $matchScore, isSaved: $isSaved, scholarshipEmoji: $scholarshipEmoji)';
}


}

/// @nodoc
abstract mixin class $ScholarshipCardDataCopyWith<$Res>  {
  factory $ScholarshipCardDataCopyWith(ScholarshipCardData value, $Res Function(ScholarshipCardData) _then) = _$ScholarshipCardDataCopyWithImpl;
@useResult
$Res call({
 String id, String title, String provider, String providerCountry, String countryFlag, String fundingType, String fundingAmount, String degreeLevel, DateTime applicationDeadline, String logoUrl, List<String> quickTags, double matchScore, bool isSaved, String scholarshipEmoji
});




}
/// @nodoc
class _$ScholarshipCardDataCopyWithImpl<$Res>
    implements $ScholarshipCardDataCopyWith<$Res> {
  _$ScholarshipCardDataCopyWithImpl(this._self, this._then);

  final ScholarshipCardData _self;
  final $Res Function(ScholarshipCardData) _then;

/// Create a copy of ScholarshipCardData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? provider = null,Object? providerCountry = null,Object? countryFlag = null,Object? fundingType = null,Object? fundingAmount = null,Object? degreeLevel = null,Object? applicationDeadline = null,Object? logoUrl = null,Object? quickTags = null,Object? matchScore = null,Object? isSaved = null,Object? scholarshipEmoji = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,providerCountry: null == providerCountry ? _self.providerCountry : providerCountry // ignore: cast_nullable_to_non_nullable
as String,countryFlag: null == countryFlag ? _self.countryFlag : countryFlag // ignore: cast_nullable_to_non_nullable
as String,fundingType: null == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as String,fundingAmount: null == fundingAmount ? _self.fundingAmount : fundingAmount // ignore: cast_nullable_to_non_nullable
as String,degreeLevel: null == degreeLevel ? _self.degreeLevel : degreeLevel // ignore: cast_nullable_to_non_nullable
as String,applicationDeadline: null == applicationDeadline ? _self.applicationDeadline : applicationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime,logoUrl: null == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String,quickTags: null == quickTags ? _self.quickTags : quickTags // ignore: cast_nullable_to_non_nullable
as List<String>,matchScore: null == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as double,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,scholarshipEmoji: null == scholarshipEmoji ? _self.scholarshipEmoji : scholarshipEmoji // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ScholarshipCardData implements ScholarshipCardData {
  const _ScholarshipCardData({required this.id, required this.title, required this.provider, required this.providerCountry, required this.countryFlag, required this.fundingType, required this.fundingAmount, required this.degreeLevel, required this.applicationDeadline, required this.logoUrl, required final  List<String> quickTags, required this.matchScore, required this.isSaved, required this.scholarshipEmoji}): _quickTags = quickTags;
  factory _ScholarshipCardData.fromJson(Map<String, dynamic> json) => _$ScholarshipCardDataFromJson(json);

@override final  String id;
@override final  String title;
@override final  String provider;
@override final  String providerCountry;
@override final  String countryFlag;
@override final  String fundingType;
@override final  String fundingAmount;
@override final  String degreeLevel;
@override final  DateTime applicationDeadline;
@override final  String logoUrl;
 final  List<String> _quickTags;
@override List<String> get quickTags {
  if (_quickTags is EqualUnmodifiableListView) return _quickTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quickTags);
}

@override final  double matchScore;
@override final  bool isSaved;
@override final  String scholarshipEmoji;

/// Create a copy of ScholarshipCardData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScholarshipCardDataCopyWith<_ScholarshipCardData> get copyWith => __$ScholarshipCardDataCopyWithImpl<_ScholarshipCardData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScholarshipCardDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScholarshipCardData&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerCountry, providerCountry) || other.providerCountry == providerCountry)&&(identical(other.countryFlag, countryFlag) || other.countryFlag == countryFlag)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.fundingAmount, fundingAmount) || other.fundingAmount == fundingAmount)&&(identical(other.degreeLevel, degreeLevel) || other.degreeLevel == degreeLevel)&&(identical(other.applicationDeadline, applicationDeadline) || other.applicationDeadline == applicationDeadline)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&const DeepCollectionEquality().equals(other._quickTags, _quickTags)&&(identical(other.matchScore, matchScore) || other.matchScore == matchScore)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.scholarshipEmoji, scholarshipEmoji) || other.scholarshipEmoji == scholarshipEmoji));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,provider,providerCountry,countryFlag,fundingType,fundingAmount,degreeLevel,applicationDeadline,logoUrl,const DeepCollectionEquality().hash(_quickTags),matchScore,isSaved,scholarshipEmoji);

@override
String toString() {
  return 'ScholarshipCardData(id: $id, title: $title, provider: $provider, providerCountry: $providerCountry, countryFlag: $countryFlag, fundingType: $fundingType, fundingAmount: $fundingAmount, degreeLevel: $degreeLevel, applicationDeadline: $applicationDeadline, logoUrl: $logoUrl, quickTags: $quickTags, matchScore: $matchScore, isSaved: $isSaved, scholarshipEmoji: $scholarshipEmoji)';
}


}

/// @nodoc
abstract mixin class _$ScholarshipCardDataCopyWith<$Res> implements $ScholarshipCardDataCopyWith<$Res> {
  factory _$ScholarshipCardDataCopyWith(_ScholarshipCardData value, $Res Function(_ScholarshipCardData) _then) = __$ScholarshipCardDataCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String provider, String providerCountry, String countryFlag, String fundingType, String fundingAmount, String degreeLevel, DateTime applicationDeadline, String logoUrl, List<String> quickTags, double matchScore, bool isSaved, String scholarshipEmoji
});




}
/// @nodoc
class __$ScholarshipCardDataCopyWithImpl<$Res>
    implements _$ScholarshipCardDataCopyWith<$Res> {
  __$ScholarshipCardDataCopyWithImpl(this._self, this._then);

  final _ScholarshipCardData _self;
  final $Res Function(_ScholarshipCardData) _then;

/// Create a copy of ScholarshipCardData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? provider = null,Object? providerCountry = null,Object? countryFlag = null,Object? fundingType = null,Object? fundingAmount = null,Object? degreeLevel = null,Object? applicationDeadline = null,Object? logoUrl = null,Object? quickTags = null,Object? matchScore = null,Object? isSaved = null,Object? scholarshipEmoji = null,}) {
  return _then(_ScholarshipCardData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,providerCountry: null == providerCountry ? _self.providerCountry : providerCountry // ignore: cast_nullable_to_non_nullable
as String,countryFlag: null == countryFlag ? _self.countryFlag : countryFlag // ignore: cast_nullable_to_non_nullable
as String,fundingType: null == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as String,fundingAmount: null == fundingAmount ? _self.fundingAmount : fundingAmount // ignore: cast_nullable_to_non_nullable
as String,degreeLevel: null == degreeLevel ? _self.degreeLevel : degreeLevel // ignore: cast_nullable_to_non_nullable
as String,applicationDeadline: null == applicationDeadline ? _self.applicationDeadline : applicationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime,logoUrl: null == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String,quickTags: null == quickTags ? _self._quickTags : quickTags // ignore: cast_nullable_to_non_nullable
as List<String>,matchScore: null == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as double,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,scholarshipEmoji: null == scholarshipEmoji ? _self.scholarshipEmoji : scholarshipEmoji // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
