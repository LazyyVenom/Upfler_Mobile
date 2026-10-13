// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitTemplate {

 String get id;@JsonKey(name: 'category_name') String get categoryName; String get name;@JsonKey(name: 'icon_url') String? get iconUrl;@JsonKey(name: 'habit_type') HabitType get habitType;@JsonKey(name: 'unit_name') String get unitName;@JsonKey(name: 'unit_abbreviation') String? get unitAbbreviation;
/// Create a copy of HabitTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTemplateCopyWith<HabitTemplate> get copyWith => _$HabitTemplateCopyWithImpl<HabitTemplate>(this as HabitTemplate, _$identity);

  /// Serializes this HabitTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTemplate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iconUrl, _this.iconUrl) || other.iconUrl == _this.iconUrl)&&(identical(other.habitType, _this.habitType) || other.habitType == _this.habitType)&&(identical(other.unitName, _this.unitName) || other.unitName == _this.unitName)&&(identical(other.unitAbbreviation, _this.unitAbbreviation) || other.unitAbbreviation == _this.unitAbbreviation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitTemplate;
  return Object.hash(runtimeType,_this.id,_this.categoryName,_this.name,_this.iconUrl,_this.habitType,_this.unitName,_this.unitAbbreviation);
}

@override
String toString() {
  final _this = this as HabitTemplate;
  return 'HabitTemplate(id: ${_this.id}, categoryName: ${_this.categoryName}, name: ${_this.name}, iconUrl: ${_this.iconUrl}, habitType: ${_this.habitType}, unitName: ${_this.unitName}, unitAbbreviation: ${_this.unitAbbreviation})';
}


}

/// @nodoc
abstract mixin class $HabitTemplateCopyWith<$Res>  {
  factory $HabitTemplateCopyWith(HabitTemplate value, $Res Function(HabitTemplate) _then) = _$HabitTemplateCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'category_name') String categoryName, String name,@JsonKey(name: 'icon_url') String? iconUrl,@JsonKey(name: 'habit_type') HabitType habitType,@JsonKey(name: 'unit_name') String unitName,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation
});




}
/// @nodoc
class _$HabitTemplateCopyWithImpl<$Res>
    implements $HabitTemplateCopyWith<$Res> {
  _$HabitTemplateCopyWithImpl(this._self, this._then);

  final HabitTemplate _self;
  final $Res Function(HabitTemplate) _then;

/// Create a copy of HabitTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryName = null,Object? name = null,Object? iconUrl = freezed,Object? habitType = null,Object? unitName = null,Object? unitAbbreviation = freezed,}) {
  return _then(HabitTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,habitType: null == habitType ? _self.habitType : habitType // ignore: cast_nullable_to_non_nullable
as HabitType,unitName: null == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTemplate].
extension HabitTemplatePatterns on HabitTemplate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitTemplate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitTemplate value)  $default,){
final _that = this;
switch (_that) {
case _HabitTemplate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _HabitTemplate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'category_name')  String categoryName,  String name, @JsonKey(name: 'icon_url')  String? iconUrl, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'unit_name')  String unitName, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitTemplate() when $default != null:
return $default(_that.id,_that.categoryName,_that.name,_that.iconUrl,_that.habitType,_that.unitName,_that.unitAbbreviation);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'category_name')  String categoryName,  String name, @JsonKey(name: 'icon_url')  String? iconUrl, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'unit_name')  String unitName, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation)  $default,) {final _that = this;
switch (_that) {
case _HabitTemplate():
return $default(_that.id,_that.categoryName,_that.name,_that.iconUrl,_that.habitType,_that.unitName,_that.unitAbbreviation);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'category_name')  String categoryName,  String name, @JsonKey(name: 'icon_url')  String? iconUrl, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'unit_name')  String unitName, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation)?  $default,) {final _that = this;
switch (_that) {
case _HabitTemplate() when $default != null:
return $default(_that.id,_that.categoryName,_that.name,_that.iconUrl,_that.habitType,_that.unitName,_that.unitAbbreviation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitTemplate implements HabitTemplate {
  const _HabitTemplate({required this.id, @JsonKey(name: 'category_name') required this.categoryName, required this.name, @JsonKey(name: 'icon_url') this.iconUrl, @JsonKey(name: 'habit_type') required this.habitType, @JsonKey(name: 'unit_name') required this.unitName, @JsonKey(name: 'unit_abbreviation') this.unitAbbreviation});
  factory _HabitTemplate.fromJson(Map<String, dynamic> json) => _$HabitTemplateFromJson(json);

@override final  String id;
@override@JsonKey(name: 'category_name') final  String categoryName;
@override final  String name;
@override@JsonKey(name: 'icon_url') final  String? iconUrl;
@override@JsonKey(name: 'habit_type') final  HabitType habitType;
@override@JsonKey(name: 'unit_name') final  String unitName;
@override@JsonKey(name: 'unit_abbreviation') final  String? unitAbbreviation;

/// Create a copy of HabitTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitTemplateCopyWith<_HabitTemplate> get copyWith => __$HabitTemplateCopyWithImpl<_HabitTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.name, name) || other.name == name)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.habitType, habitType) || other.habitType == habitType)&&(identical(other.unitName, unitName) || other.unitName == unitName)&&(identical(other.unitAbbreviation, unitAbbreviation) || other.unitAbbreviation == unitAbbreviation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,categoryName,name,iconUrl,habitType,unitName,unitAbbreviation);
}

@override
String toString() {
    return 'HabitTemplate(id: $id, categoryName: $categoryName, name: $name, iconUrl: $iconUrl, habitType: $habitType, unitName: $unitName, unitAbbreviation: $unitAbbreviation)';
}


}

/// @nodoc
abstract mixin class _$HabitTemplateCopyWith<$Res> implements $HabitTemplateCopyWith<$Res> {
  factory _$HabitTemplateCopyWith(_HabitTemplate value, $Res Function(_HabitTemplate) _then) = __$HabitTemplateCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'category_name') String categoryName, String name,@JsonKey(name: 'icon_url') String? iconUrl,@JsonKey(name: 'habit_type') HabitType habitType,@JsonKey(name: 'unit_name') String unitName,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation
});




}
/// @nodoc
class __$HabitTemplateCopyWithImpl<$Res>
    implements _$HabitTemplateCopyWith<$Res> {
  __$HabitTemplateCopyWithImpl(this._self, this._then);

  final _HabitTemplate _self;
  final $Res Function(_HabitTemplate) _then;

/// Create a copy of HabitTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryName = null,Object? name = null,Object? iconUrl = freezed,Object? habitType = null,Object? unitName = null,Object? unitAbbreviation = freezed,}) {
  return _then(_HabitTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,habitType: null == habitType ? _self.habitType : habitType // ignore: cast_nullable_to_non_nullable
as HabitType,unitName: null == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
