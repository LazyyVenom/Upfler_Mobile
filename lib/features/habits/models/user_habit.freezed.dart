// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserHabit {

@JsonKey(name: 'template_id') String get templateId; String get name; double get value; int get streak;@JsonKey(name: 'target_value') double get targetValue;@JsonKey(name: 'unit_name') String? get unitName;@JsonKey(name: 'unit_abbreviation') String? get unitAbbreviation;@JsonKey(name: 'min_value') double get minValue;@JsonKey(name: 'target_type') TargetType get targetType;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;
/// Create a copy of UserHabit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserHabitCopyWith<UserHabit> get copyWith => _$UserHabitCopyWithImpl<UserHabit>(this as UserHabit, _$identity);

  /// Serializes this UserHabit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserHabit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserHabit&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.unitName, _this.unitName) || other.unitName == _this.unitName)&&(identical(other.unitAbbreviation, _this.unitAbbreviation) || other.unitAbbreviation == _this.unitAbbreviation)&&(identical(other.minValue, _this.minValue) || other.minValue == _this.minValue)&&(identical(other.targetType, _this.targetType) || other.targetType == _this.targetType)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserHabit;
  return Object.hash(runtimeType,_this.templateId,_this.name,_this.value,_this.streak,_this.targetValue,_this.unitName,_this.unitAbbreviation,_this.minValue,_this.targetType,_this.publishingType);
}

@override
String toString() {
  final _this = this as UserHabit;
  return 'UserHabit(templateId: ${_this.templateId}, name: ${_this.name}, value: ${_this.value}, streak: ${_this.streak}, targetValue: ${_this.targetValue}, unitName: ${_this.unitName}, unitAbbreviation: ${_this.unitAbbreviation}, minValue: ${_this.minValue}, targetType: ${_this.targetType}, publishingType: ${_this.publishingType})';
}


}

/// @nodoc
abstract mixin class $UserHabitCopyWith<$Res>  {
  factory $UserHabitCopyWith(UserHabit value, $Res Function(UserHabit) _then) = _$UserHabitCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'template_id') String templateId, String name, double value, int streak,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'unit_name') String? unitName,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,@JsonKey(name: 'min_value') double minValue,@JsonKey(name: 'target_type') TargetType targetType,@JsonKey(name: 'publishing_type') PublishingType? publishingType
});




}
/// @nodoc
class _$UserHabitCopyWithImpl<$Res>
    implements $UserHabitCopyWith<$Res> {
  _$UserHabitCopyWithImpl(this._self, this._then);

  final UserHabit _self;
  final $Res Function(UserHabit) _then;

/// Create a copy of UserHabit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templateId = null,Object? name = null,Object? value = null,Object? streak = null,Object? targetValue = null,Object? unitName = freezed,Object? unitAbbreviation = freezed,Object? minValue = null,Object? targetType = null,Object? publishingType = freezed,}) {
  return _then(UserHabit(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,unitName: freezed == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String?,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserHabit].
extension UserHabitPatterns on UserHabit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserHabit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserHabit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserHabit value)  $default,){
final _that = this;
switch (_that) {
case _UserHabit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserHabit value)?  $default,){
final _that = this;
switch (_that) {
case _UserHabit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId,  String name,  double value,  int streak, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_name')  String? unitName, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation, @JsonKey(name: 'min_value')  double minValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserHabit() when $default != null:
return $default(_that.templateId,_that.name,_that.value,_that.streak,_that.targetValue,_that.unitName,_that.unitAbbreviation,_that.minValue,_that.targetType,_that.publishingType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId,  String name,  double value,  int streak, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_name')  String? unitName, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation, @JsonKey(name: 'min_value')  double minValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)  $default,) {final _that = this;
switch (_that) {
case _UserHabit():
return $default(_that.templateId,_that.name,_that.value,_that.streak,_that.targetValue,_that.unitName,_that.unitAbbreviation,_that.minValue,_that.targetType,_that.publishingType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'template_id')  String templateId,  String name,  double value,  int streak, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_name')  String? unitName, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation, @JsonKey(name: 'min_value')  double minValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)?  $default,) {final _that = this;
switch (_that) {
case _UserHabit() when $default != null:
return $default(_that.templateId,_that.name,_that.value,_that.streak,_that.targetValue,_that.unitName,_that.unitAbbreviation,_that.minValue,_that.targetType,_that.publishingType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserHabit implements UserHabit {
  const _UserHabit({@JsonKey(name: 'template_id') required this.templateId, required this.name, required this.value, required this.streak, @JsonKey(name: 'target_value') required this.targetValue, @JsonKey(name: 'unit_name') this.unitName, @JsonKey(name: 'unit_abbreviation') this.unitAbbreviation, @JsonKey(name: 'min_value') this.minValue = 0, @JsonKey(name: 'target_type') this.targetType = TargetType.daily, @JsonKey(name: 'publishing_type') this.publishingType});
  factory _UserHabit.fromJson(Map<String, dynamic> json) => _$UserHabitFromJson(json);

@override@JsonKey(name: 'template_id') final  String templateId;
@override final  String name;
@override final  double value;
@override final  int streak;
@override@JsonKey(name: 'target_value') final  double targetValue;
@override@JsonKey(name: 'unit_name') final  String? unitName;
@override@JsonKey(name: 'unit_abbreviation') final  String? unitAbbreviation;
@override@JsonKey(name: 'min_value') final  double minValue;
@override@JsonKey(name: 'target_type') final  TargetType targetType;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;

/// Create a copy of UserHabit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserHabitCopyWith<_UserHabit> get copyWith => __$UserHabitCopyWithImpl<_UserHabit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserHabitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserHabit&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.unitName, unitName) || other.unitName == unitName)&&(identical(other.unitAbbreviation, unitAbbreviation) || other.unitAbbreviation == unitAbbreviation)&&(identical(other.minValue, minValue) || other.minValue == minValue)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,templateId,name,value,streak,targetValue,unitName,unitAbbreviation,minValue,targetType,publishingType);
}

@override
String toString() {
    return 'UserHabit(templateId: $templateId, name: $name, value: $value, streak: $streak, targetValue: $targetValue, unitName: $unitName, unitAbbreviation: $unitAbbreviation, minValue: $minValue, targetType: $targetType, publishingType: $publishingType)';
}


}

/// @nodoc
abstract mixin class _$UserHabitCopyWith<$Res> implements $UserHabitCopyWith<$Res> {
  factory _$UserHabitCopyWith(_UserHabit value, $Res Function(_UserHabit) _then) = __$UserHabitCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'template_id') String templateId, String name, double value, int streak,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'unit_name') String? unitName,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,@JsonKey(name: 'min_value') double minValue,@JsonKey(name: 'target_type') TargetType targetType,@JsonKey(name: 'publishing_type') PublishingType? publishingType
});




}
/// @nodoc
class __$UserHabitCopyWithImpl<$Res>
    implements _$UserHabitCopyWith<$Res> {
  __$UserHabitCopyWithImpl(this._self, this._then);

  final _UserHabit _self;
  final $Res Function(_UserHabit) _then;

/// Create a copy of UserHabit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templateId = null,Object? name = null,Object? value = null,Object? streak = null,Object? targetValue = null,Object? unitName = freezed,Object? unitAbbreviation = freezed,Object? minValue = null,Object? targetType = null,Object? publishingType = freezed,}) {
  return _then(_UserHabit(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,unitName: freezed == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String?,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,
  ));
}


}

// dart format on
