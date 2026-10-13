// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'xp_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$XpStatus {

 int get xp; int get level;@JsonKey(name: 'required_xp') int get requiredXp;@JsonKey(name: 'level_name') String get levelName; String get tier;@JsonKey(name: 'current_level_xp') int get currentLevelXp;@JsonKey(name: 'next_level_xp') int? get nextLevelXp;@JsonKey(name: 'xp_into_level') int get xpIntoLevel;@JsonKey(name: 'xp_for_next_level') int? get xpForNextLevel;@JsonKey(name: 'is_max_level') bool get isMaxLevel;
/// Create a copy of XpStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XpStatusCopyWith<XpStatus> get copyWith => _$XpStatusCopyWithImpl<XpStatus>(this as XpStatus, _$identity);

  /// Serializes this XpStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XpStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XpStatus&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.requiredXp, _this.requiredXp) || other.requiredXp == _this.requiredXp)&&(identical(other.levelName, _this.levelName) || other.levelName == _this.levelName)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.currentLevelXp, _this.currentLevelXp) || other.currentLevelXp == _this.currentLevelXp)&&(identical(other.nextLevelXp, _this.nextLevelXp) || other.nextLevelXp == _this.nextLevelXp)&&(identical(other.xpIntoLevel, _this.xpIntoLevel) || other.xpIntoLevel == _this.xpIntoLevel)&&(identical(other.xpForNextLevel, _this.xpForNextLevel) || other.xpForNextLevel == _this.xpForNextLevel)&&(identical(other.isMaxLevel, _this.isMaxLevel) || other.isMaxLevel == _this.isMaxLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XpStatus;
  return Object.hash(runtimeType,_this.xp,_this.level,_this.requiredXp,_this.levelName,_this.tier,_this.currentLevelXp,_this.nextLevelXp,_this.xpIntoLevel,_this.xpForNextLevel,_this.isMaxLevel);
}

@override
String toString() {
  final _this = this as XpStatus;
  return 'XpStatus(xp: ${_this.xp}, level: ${_this.level}, requiredXp: ${_this.requiredXp}, levelName: ${_this.levelName}, tier: ${_this.tier}, currentLevelXp: ${_this.currentLevelXp}, nextLevelXp: ${_this.nextLevelXp}, xpIntoLevel: ${_this.xpIntoLevel}, xpForNextLevel: ${_this.xpForNextLevel}, isMaxLevel: ${_this.isMaxLevel})';
}


}

/// @nodoc
abstract mixin class $XpStatusCopyWith<$Res>  {
  factory $XpStatusCopyWith(XpStatus value, $Res Function(XpStatus) _then) = _$XpStatusCopyWithImpl;
@useResult
$Res call({
 int xp, int level,@JsonKey(name: 'required_xp') int requiredXp,@JsonKey(name: 'level_name') String levelName, String tier,@JsonKey(name: 'current_level_xp') int currentLevelXp,@JsonKey(name: 'next_level_xp') int? nextLevelXp,@JsonKey(name: 'xp_into_level') int xpIntoLevel,@JsonKey(name: 'xp_for_next_level') int? xpForNextLevel,@JsonKey(name: 'is_max_level') bool isMaxLevel
});




}
/// @nodoc
class _$XpStatusCopyWithImpl<$Res>
    implements $XpStatusCopyWith<$Res> {
  _$XpStatusCopyWithImpl(this._self, this._then);

  final XpStatus _self;
  final $Res Function(XpStatus) _then;

/// Create a copy of XpStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? xp = null,Object? level = null,Object? requiredXp = null,Object? levelName = null,Object? tier = null,Object? currentLevelXp = null,Object? nextLevelXp = freezed,Object? xpIntoLevel = null,Object? xpForNextLevel = freezed,Object? isMaxLevel = null,}) {
  return _then(XpStatus(
xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,requiredXp: null == requiredXp ? _self.requiredXp : requiredXp // ignore: cast_nullable_to_non_nullable
as int,levelName: null == levelName ? _self.levelName : levelName // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,currentLevelXp: null == currentLevelXp ? _self.currentLevelXp : currentLevelXp // ignore: cast_nullable_to_non_nullable
as int,nextLevelXp: freezed == nextLevelXp ? _self.nextLevelXp : nextLevelXp // ignore: cast_nullable_to_non_nullable
as int?,xpIntoLevel: null == xpIntoLevel ? _self.xpIntoLevel : xpIntoLevel // ignore: cast_nullable_to_non_nullable
as int,xpForNextLevel: freezed == xpForNextLevel ? _self.xpForNextLevel : xpForNextLevel // ignore: cast_nullable_to_non_nullable
as int?,isMaxLevel: null == isMaxLevel ? _self.isMaxLevel : isMaxLevel // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [XpStatus].
extension XpStatusPatterns on XpStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XpStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XpStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XpStatus value)  $default,){
final _that = this;
switch (_that) {
case _XpStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XpStatus value)?  $default,){
final _that = this;
switch (_that) {
case _XpStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int xp,  int level, @JsonKey(name: 'required_xp')  int requiredXp, @JsonKey(name: 'level_name')  String levelName,  String tier, @JsonKey(name: 'current_level_xp')  int currentLevelXp, @JsonKey(name: 'next_level_xp')  int? nextLevelXp, @JsonKey(name: 'xp_into_level')  int xpIntoLevel, @JsonKey(name: 'xp_for_next_level')  int? xpForNextLevel, @JsonKey(name: 'is_max_level')  bool isMaxLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XpStatus() when $default != null:
return $default(_that.xp,_that.level,_that.requiredXp,_that.levelName,_that.tier,_that.currentLevelXp,_that.nextLevelXp,_that.xpIntoLevel,_that.xpForNextLevel,_that.isMaxLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int xp,  int level, @JsonKey(name: 'required_xp')  int requiredXp, @JsonKey(name: 'level_name')  String levelName,  String tier, @JsonKey(name: 'current_level_xp')  int currentLevelXp, @JsonKey(name: 'next_level_xp')  int? nextLevelXp, @JsonKey(name: 'xp_into_level')  int xpIntoLevel, @JsonKey(name: 'xp_for_next_level')  int? xpForNextLevel, @JsonKey(name: 'is_max_level')  bool isMaxLevel)  $default,) {final _that = this;
switch (_that) {
case _XpStatus():
return $default(_that.xp,_that.level,_that.requiredXp,_that.levelName,_that.tier,_that.currentLevelXp,_that.nextLevelXp,_that.xpIntoLevel,_that.xpForNextLevel,_that.isMaxLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int xp,  int level, @JsonKey(name: 'required_xp')  int requiredXp, @JsonKey(name: 'level_name')  String levelName,  String tier, @JsonKey(name: 'current_level_xp')  int currentLevelXp, @JsonKey(name: 'next_level_xp')  int? nextLevelXp, @JsonKey(name: 'xp_into_level')  int xpIntoLevel, @JsonKey(name: 'xp_for_next_level')  int? xpForNextLevel, @JsonKey(name: 'is_max_level')  bool isMaxLevel)?  $default,) {final _that = this;
switch (_that) {
case _XpStatus() when $default != null:
return $default(_that.xp,_that.level,_that.requiredXp,_that.levelName,_that.tier,_that.currentLevelXp,_that.nextLevelXp,_that.xpIntoLevel,_that.xpForNextLevel,_that.isMaxLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XpStatus implements XpStatus {
  const _XpStatus({required this.xp, required this.level, @JsonKey(name: 'required_xp') required this.requiredXp, @JsonKey(name: 'level_name') required this.levelName, required this.tier, @JsonKey(name: 'current_level_xp') required this.currentLevelXp, @JsonKey(name: 'next_level_xp') this.nextLevelXp, @JsonKey(name: 'xp_into_level') required this.xpIntoLevel, @JsonKey(name: 'xp_for_next_level') this.xpForNextLevel, @JsonKey(name: 'is_max_level') required this.isMaxLevel});
  factory _XpStatus.fromJson(Map<String, dynamic> json) => _$XpStatusFromJson(json);

@override final  int xp;
@override final  int level;
@override@JsonKey(name: 'required_xp') final  int requiredXp;
@override@JsonKey(name: 'level_name') final  String levelName;
@override final  String tier;
@override@JsonKey(name: 'current_level_xp') final  int currentLevelXp;
@override@JsonKey(name: 'next_level_xp') final  int? nextLevelXp;
@override@JsonKey(name: 'xp_into_level') final  int xpIntoLevel;
@override@JsonKey(name: 'xp_for_next_level') final  int? xpForNextLevel;
@override@JsonKey(name: 'is_max_level') final  bool isMaxLevel;

/// Create a copy of XpStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XpStatusCopyWith<_XpStatus> get copyWith => __$XpStatusCopyWithImpl<_XpStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XpStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XpStatus&&(identical(other.xp, xp) || other.xp == xp)&&(identical(other.level, level) || other.level == level)&&(identical(other.requiredXp, requiredXp) || other.requiredXp == requiredXp)&&(identical(other.levelName, levelName) || other.levelName == levelName)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.currentLevelXp, currentLevelXp) || other.currentLevelXp == currentLevelXp)&&(identical(other.nextLevelXp, nextLevelXp) || other.nextLevelXp == nextLevelXp)&&(identical(other.xpIntoLevel, xpIntoLevel) || other.xpIntoLevel == xpIntoLevel)&&(identical(other.xpForNextLevel, xpForNextLevel) || other.xpForNextLevel == xpForNextLevel)&&(identical(other.isMaxLevel, isMaxLevel) || other.isMaxLevel == isMaxLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,xp,level,requiredXp,levelName,tier,currentLevelXp,nextLevelXp,xpIntoLevel,xpForNextLevel,isMaxLevel);
}

@override
String toString() {
    return 'XpStatus(xp: $xp, level: $level, requiredXp: $requiredXp, levelName: $levelName, tier: $tier, currentLevelXp: $currentLevelXp, nextLevelXp: $nextLevelXp, xpIntoLevel: $xpIntoLevel, xpForNextLevel: $xpForNextLevel, isMaxLevel: $isMaxLevel)';
}


}

/// @nodoc
abstract mixin class _$XpStatusCopyWith<$Res> implements $XpStatusCopyWith<$Res> {
  factory _$XpStatusCopyWith(_XpStatus value, $Res Function(_XpStatus) _then) = __$XpStatusCopyWithImpl;
@override @useResult
$Res call({
 int xp, int level,@JsonKey(name: 'required_xp') int requiredXp,@JsonKey(name: 'level_name') String levelName, String tier,@JsonKey(name: 'current_level_xp') int currentLevelXp,@JsonKey(name: 'next_level_xp') int? nextLevelXp,@JsonKey(name: 'xp_into_level') int xpIntoLevel,@JsonKey(name: 'xp_for_next_level') int? xpForNextLevel,@JsonKey(name: 'is_max_level') bool isMaxLevel
});




}
/// @nodoc
class __$XpStatusCopyWithImpl<$Res>
    implements _$XpStatusCopyWith<$Res> {
  __$XpStatusCopyWithImpl(this._self, this._then);

  final _XpStatus _self;
  final $Res Function(_XpStatus) _then;

/// Create a copy of XpStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? xp = null,Object? level = null,Object? requiredXp = null,Object? levelName = null,Object? tier = null,Object? currentLevelXp = null,Object? nextLevelXp = freezed,Object? xpIntoLevel = null,Object? xpForNextLevel = freezed,Object? isMaxLevel = null,}) {
  return _then(_XpStatus(
xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,requiredXp: null == requiredXp ? _self.requiredXp : requiredXp // ignore: cast_nullable_to_non_nullable
as int,levelName: null == levelName ? _self.levelName : levelName // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,currentLevelXp: null == currentLevelXp ? _self.currentLevelXp : currentLevelXp // ignore: cast_nullable_to_non_nullable
as int,nextLevelXp: freezed == nextLevelXp ? _self.nextLevelXp : nextLevelXp // ignore: cast_nullable_to_non_nullable
as int?,xpIntoLevel: null == xpIntoLevel ? _self.xpIntoLevel : xpIntoLevel // ignore: cast_nullable_to_non_nullable
as int,xpForNextLevel: freezed == xpForNextLevel ? _self.xpForNextLevel : xpForNextLevel // ignore: cast_nullable_to_non_nullable
as int?,isMaxLevel: null == isMaxLevel ? _self.isMaxLevel : isMaxLevel // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
