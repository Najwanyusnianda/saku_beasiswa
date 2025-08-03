// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scholarship_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScholarshipFilter {

 String? get keyword; List<String>? get countries; List<String>? get degrees; List<String>? get fieldsOfStudy;
/// Create a copy of ScholarshipFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScholarshipFilterCopyWith<ScholarshipFilter> get copyWith => _$ScholarshipFilterCopyWithImpl<ScholarshipFilter>(this as ScholarshipFilter, _$identity);

  /// Serializes this ScholarshipFilter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScholarshipFilter&&(identical(other.keyword, keyword) || other.keyword == keyword)&&const DeepCollectionEquality().equals(other.countries, countries)&&const DeepCollectionEquality().equals(other.degrees, degrees)&&const DeepCollectionEquality().equals(other.fieldsOfStudy, fieldsOfStudy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,keyword,const DeepCollectionEquality().hash(countries),const DeepCollectionEquality().hash(degrees),const DeepCollectionEquality().hash(fieldsOfStudy));

@override
String toString() {
  return 'ScholarshipFilter(keyword: $keyword, countries: $countries, degrees: $degrees, fieldsOfStudy: $fieldsOfStudy)';
}


}

/// @nodoc
abstract mixin class $ScholarshipFilterCopyWith<$Res>  {
  factory $ScholarshipFilterCopyWith(ScholarshipFilter value, $Res Function(ScholarshipFilter) _then) = _$ScholarshipFilterCopyWithImpl;
@useResult
$Res call({
 String? keyword, List<String>? countries, List<String>? degrees, List<String>? fieldsOfStudy
});




}
/// @nodoc
class _$ScholarshipFilterCopyWithImpl<$Res>
    implements $ScholarshipFilterCopyWith<$Res> {
  _$ScholarshipFilterCopyWithImpl(this._self, this._then);

  final ScholarshipFilter _self;
  final $Res Function(ScholarshipFilter) _then;

/// Create a copy of ScholarshipFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? keyword = freezed,Object? countries = freezed,Object? degrees = freezed,Object? fieldsOfStudy = freezed,}) {
  return _then(_self.copyWith(
keyword: freezed == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String?,countries: freezed == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<String>?,degrees: freezed == degrees ? _self.degrees : degrees // ignore: cast_nullable_to_non_nullable
as List<String>?,fieldsOfStudy: freezed == fieldsOfStudy ? _self.fieldsOfStudy : fieldsOfStudy // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ScholarshipFilter implements ScholarshipFilter {
  const _ScholarshipFilter({this.keyword, final  List<String>? countries, final  List<String>? degrees, final  List<String>? fieldsOfStudy}): _countries = countries,_degrees = degrees,_fieldsOfStudy = fieldsOfStudy;
  factory _ScholarshipFilter.fromJson(Map<String, dynamic> json) => _$ScholarshipFilterFromJson(json);

@override final  String? keyword;
 final  List<String>? _countries;
@override List<String>? get countries {
  final value = _countries;
  if (value == null) return null;
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _degrees;
@override List<String>? get degrees {
  final value = _degrees;
  if (value == null) return null;
  if (_degrees is EqualUnmodifiableListView) return _degrees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _fieldsOfStudy;
@override List<String>? get fieldsOfStudy {
  final value = _fieldsOfStudy;
  if (value == null) return null;
  if (_fieldsOfStudy is EqualUnmodifiableListView) return _fieldsOfStudy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ScholarshipFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScholarshipFilterCopyWith<_ScholarshipFilter> get copyWith => __$ScholarshipFilterCopyWithImpl<_ScholarshipFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScholarshipFilterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScholarshipFilter&&(identical(other.keyword, keyword) || other.keyword == keyword)&&const DeepCollectionEquality().equals(other._countries, _countries)&&const DeepCollectionEquality().equals(other._degrees, _degrees)&&const DeepCollectionEquality().equals(other._fieldsOfStudy, _fieldsOfStudy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,keyword,const DeepCollectionEquality().hash(_countries),const DeepCollectionEquality().hash(_degrees),const DeepCollectionEquality().hash(_fieldsOfStudy));

@override
String toString() {
  return 'ScholarshipFilter(keyword: $keyword, countries: $countries, degrees: $degrees, fieldsOfStudy: $fieldsOfStudy)';
}


}

/// @nodoc
abstract mixin class _$ScholarshipFilterCopyWith<$Res> implements $ScholarshipFilterCopyWith<$Res> {
  factory _$ScholarshipFilterCopyWith(_ScholarshipFilter value, $Res Function(_ScholarshipFilter) _then) = __$ScholarshipFilterCopyWithImpl;
@override @useResult
$Res call({
 String? keyword, List<String>? countries, List<String>? degrees, List<String>? fieldsOfStudy
});




}
/// @nodoc
class __$ScholarshipFilterCopyWithImpl<$Res>
    implements _$ScholarshipFilterCopyWith<$Res> {
  __$ScholarshipFilterCopyWithImpl(this._self, this._then);

  final _ScholarshipFilter _self;
  final $Res Function(_ScholarshipFilter) _then;

/// Create a copy of ScholarshipFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? keyword = freezed,Object? countries = freezed,Object? degrees = freezed,Object? fieldsOfStudy = freezed,}) {
  return _then(_ScholarshipFilter(
keyword: freezed == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String?,countries: freezed == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<String>?,degrees: freezed == degrees ? _self._degrees : degrees // ignore: cast_nullable_to_non_nullable
as List<String>?,fieldsOfStudy: freezed == fieldsOfStudy ? _self._fieldsOfStudy : fieldsOfStudy // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$QuickFilter {

 String get id; String get label; String get emoji; bool get isSelected; QuickFilterType get type; String? get value;
/// Create a copy of QuickFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickFilterCopyWith<QuickFilter> get copyWith => _$QuickFilterCopyWithImpl<QuickFilter>(this as QuickFilter, _$identity);

  /// Serializes this QuickFilter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickFilter&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.isSelected, isSelected) || other.isSelected == isSelected)&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,label,emoji,isSelected,type,value);

@override
String toString() {
  return 'QuickFilter(id: $id, label: $label, emoji: $emoji, isSelected: $isSelected, type: $type, value: $value)';
}


}

/// @nodoc
abstract mixin class $QuickFilterCopyWith<$Res>  {
  factory $QuickFilterCopyWith(QuickFilter value, $Res Function(QuickFilter) _then) = _$QuickFilterCopyWithImpl;
@useResult
$Res call({
 String id, String label, String emoji, bool isSelected, QuickFilterType type, String? value
});




}
/// @nodoc
class _$QuickFilterCopyWithImpl<$Res>
    implements $QuickFilterCopyWith<$Res> {
  _$QuickFilterCopyWithImpl(this._self, this._then);

  final QuickFilter _self;
  final $Res Function(QuickFilter) _then;

/// Create a copy of QuickFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? emoji = null,Object? isSelected = null,Object? type = null,Object? value = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,isSelected: null == isSelected ? _self.isSelected : isSelected // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as QuickFilterType,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _QuickFilter implements QuickFilter {
  const _QuickFilter({required this.id, required this.label, required this.emoji, this.isSelected = false, required this.type, this.value});
  factory _QuickFilter.fromJson(Map<String, dynamic> json) => _$QuickFilterFromJson(json);

@override final  String id;
@override final  String label;
@override final  String emoji;
@override@JsonKey() final  bool isSelected;
@override final  QuickFilterType type;
@override final  String? value;

/// Create a copy of QuickFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickFilterCopyWith<_QuickFilter> get copyWith => __$QuickFilterCopyWithImpl<_QuickFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuickFilterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickFilter&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.isSelected, isSelected) || other.isSelected == isSelected)&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,label,emoji,isSelected,type,value);

@override
String toString() {
  return 'QuickFilter(id: $id, label: $label, emoji: $emoji, isSelected: $isSelected, type: $type, value: $value)';
}


}

/// @nodoc
abstract mixin class _$QuickFilterCopyWith<$Res> implements $QuickFilterCopyWith<$Res> {
  factory _$QuickFilterCopyWith(_QuickFilter value, $Res Function(_QuickFilter) _then) = __$QuickFilterCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String emoji, bool isSelected, QuickFilterType type, String? value
});




}
/// @nodoc
class __$QuickFilterCopyWithImpl<$Res>
    implements _$QuickFilterCopyWith<$Res> {
  __$QuickFilterCopyWithImpl(this._self, this._then);

  final _QuickFilter _self;
  final $Res Function(_QuickFilter) _then;

/// Create a copy of QuickFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? emoji = null,Object? isSelected = null,Object? type = null,Object? value = freezed,}) {
  return _then(_QuickFilter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,isSelected: null == isSelected ? _self.isSelected : isSelected // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as QuickFilterType,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
