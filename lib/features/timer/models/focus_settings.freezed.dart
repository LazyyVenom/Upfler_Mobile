// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FocusSettings {

@JsonKey(name: 'focus_minutes') int get focusMinutes;@JsonKey(name: 'short_break_minutes') int get shortBreakMinutes;@JsonKey(name: 'long_break_minutes') int get longBreakMinutes;@JsonKey(name: 'long_break_interval') int get longBreakInterval;@JsonKey(name: 'auto_log') bool get autoLog;@JsonKey(name: 'default_template_id') String? get defaultTemplateId;
/// Create a copy of FocusSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusSettingsCopyWith<FocusSettings> get copyWith => _$FocusSettingsCopyWithImpl<FocusSettings>(this as FocusSettings, _$identity);

  /// Serializes this FocusSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusSettings&&(identical(other.focusMinutes, _this.focusMinutes) || other.focusMinutes == _this.focusMinutes)&&(identical(other.shortBreakMinutes, _this.shortBreakMinutes) || other.shortBreakMinutes == _this.shortBreakMinutes)&&(identical(other.longBreakMinutes, _this.longBreakMinutes) || other.longBreakMinutes == _this.longBreakMinutes)&&(identical(other.longBreakInterval, _this.longBreakInterval) || other.longBreakInterval == _this.longBreakInterval)&&(identical(other.autoLog, _this.autoLog) || other.autoLog == _this.autoLog)&&(identical(other.defaultTemplateId, _this.defaultTemplateId) || other.defaultTemplateId == _this.defaultTemplateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusSettings;
  return Object.hash(runtimeType,_this.focusMinutes,_this.shortBreakMinutes,_this.longBreakMinutes,_this.longBreakInterval,_this.autoLog,_this.defaultTemplateId);
}

@override
String toString() {
  final _this = this as FocusSettings;
  return 'FocusSettings(focusMinutes: ${_this.focusMinutes}, shortBreakMinutes: ${_this.shortBreakMinutes}, longBreakMinutes: ${_this.longBreakMinutes}, longBreakInterval: ${_this.longBreakInterval}, autoLog: ${_this.autoLog}, defaultTemplateId: ${_this.defaultTemplateId})';
}


}

/// @nodoc
abstract mixin class $FocusSettingsCopyWith<$Res>  {
  factory $FocusSettingsCopyWith(FocusSettings value, $Res Function(FocusSettings) _then) = _$FocusSettingsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'focus_minutes') int focusMinutes,@JsonKey(name: 'short_break_minutes') int shortBreakMinutes,@JsonKey(name: 'long_break_minutes') int longBreakMinutes,@JsonKey(name: 'long_break_interval') int longBreakInterval,@JsonKey(name: 'auto_log') bool autoLog,@JsonKey(name: 'default_template_id') String? defaultTemplateId
});




}
/// @nodoc
class _$FocusSettingsCopyWithImpl<$Res>
    implements $FocusSettingsCopyWith<$Res> {
  _$FocusSettingsCopyWithImpl(this._self, this._then);

  final FocusSettings _self;
  final $Res Function(FocusSettings) _then;

/// Create a copy of FocusSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? focusMinutes = null,Object? shortBreakMinutes = null,Object? longBreakMinutes = null,Object? longBreakInterval = null,Object? autoLog = null,Object? defaultTemplateId = freezed,}) {
  return _then(FocusSettings(
focusMinutes: null == focusMinutes ? _self.focusMinutes : focusMinutes // ignore: cast_nullable_to_non_nullable
as int,shortBreakMinutes: null == shortBreakMinutes ? _self.shortBreakMinutes : shortBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,longBreakMinutes: null == longBreakMinutes ? _self.longBreakMinutes : longBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,longBreakInterval: null == longBreakInterval ? _self.longBreakInterval : longBreakInterval // ignore: cast_nullable_to_non_nullable
as int,autoLog: null == autoLog ? _self.autoLog : autoLog // ignore: cast_nullable_to_non_nullable
as bool,defaultTemplateId: freezed == defaultTemplateId ? _self.defaultTemplateId : defaultTemplateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FocusSettings].
extension FocusSettingsPatterns on FocusSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusSettings value)  $default,){
final _that = this;
switch (_that) {
case _FocusSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusSettings value)?  $default,){
final _that = this;
switch (_that) {
case _FocusSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'focus_minutes')  int focusMinutes, @JsonKey(name: 'short_break_minutes')  int shortBreakMinutes, @JsonKey(name: 'long_break_minutes')  int longBreakMinutes, @JsonKey(name: 'long_break_interval')  int longBreakInterval, @JsonKey(name: 'auto_log')  bool autoLog, @JsonKey(name: 'default_template_id')  String? defaultTemplateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusSettings() when $default != null:
return $default(_that.focusMinutes,_that.shortBreakMinutes,_that.longBreakMinutes,_that.longBreakInterval,_that.autoLog,_that.defaultTemplateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'focus_minutes')  int focusMinutes, @JsonKey(name: 'short_break_minutes')  int shortBreakMinutes, @JsonKey(name: 'long_break_minutes')  int longBreakMinutes, @JsonKey(name: 'long_break_interval')  int longBreakInterval, @JsonKey(name: 'auto_log')  bool autoLog, @JsonKey(name: 'default_template_id')  String? defaultTemplateId)  $default,) {final _that = this;
switch (_that) {
case _FocusSettings():
return $default(_that.focusMinutes,_that.shortBreakMinutes,_that.longBreakMinutes,_that.longBreakInterval,_that.autoLog,_that.defaultTemplateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'focus_minutes')  int focusMinutes, @JsonKey(name: 'short_break_minutes')  int shortBreakMinutes, @JsonKey(name: 'long_break_minutes')  int longBreakMinutes, @JsonKey(name: 'long_break_interval')  int longBreakInterval, @JsonKey(name: 'auto_log')  bool autoLog, @JsonKey(name: 'default_template_id')  String? defaultTemplateId)?  $default,) {final _that = this;
switch (_that) {
case _FocusSettings() when $default != null:
return $default(_that.focusMinutes,_that.shortBreakMinutes,_that.longBreakMinutes,_that.longBreakInterval,_that.autoLog,_that.defaultTemplateId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusSettings implements FocusSettings {
  const _FocusSettings({@JsonKey(name: 'focus_minutes') required this.focusMinutes, @JsonKey(name: 'short_break_minutes') required this.shortBreakMinutes, @JsonKey(name: 'long_break_minutes') required this.longBreakMinutes, @JsonKey(name: 'long_break_interval') required this.longBreakInterval, @JsonKey(name: 'auto_log') required this.autoLog, @JsonKey(name: 'default_template_id') this.defaultTemplateId});
  factory _FocusSettings.fromJson(Map<String, dynamic> json) => _$FocusSettingsFromJson(json);

@override@JsonKey(name: 'focus_minutes') final  int focusMinutes;
@override@JsonKey(name: 'short_break_minutes') final  int shortBreakMinutes;
@override@JsonKey(name: 'long_break_minutes') final  int longBreakMinutes;
@override@JsonKey(name: 'long_break_interval') final  int longBreakInterval;
@override@JsonKey(name: 'auto_log') final  bool autoLog;
@override@JsonKey(name: 'default_template_id') final  String? defaultTemplateId;

/// Create a copy of FocusSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusSettingsCopyWith<_FocusSettings> get copyWith => __$FocusSettingsCopyWithImpl<_FocusSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusSettings&&(identical(other.focusMinutes, focusMinutes) || other.focusMinutes == focusMinutes)&&(identical(other.shortBreakMinutes, shortBreakMinutes) || other.shortBreakMinutes == shortBreakMinutes)&&(identical(other.longBreakMinutes, longBreakMinutes) || other.longBreakMinutes == longBreakMinutes)&&(identical(other.longBreakInterval, longBreakInterval) || other.longBreakInterval == longBreakInterval)&&(identical(other.autoLog, autoLog) || other.autoLog == autoLog)&&(identical(other.defaultTemplateId, defaultTemplateId) || other.defaultTemplateId == defaultTemplateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,focusMinutes,shortBreakMinutes,longBreakMinutes,longBreakInterval,autoLog,defaultTemplateId);
}

@override
String toString() {
    return 'FocusSettings(focusMinutes: $focusMinutes, shortBreakMinutes: $shortBreakMinutes, longBreakMinutes: $longBreakMinutes, longBreakInterval: $longBreakInterval, autoLog: $autoLog, defaultTemplateId: $defaultTemplateId)';
}


}

/// @nodoc
abstract mixin class _$FocusSettingsCopyWith<$Res> implements $FocusSettingsCopyWith<$Res> {
  factory _$FocusSettingsCopyWith(_FocusSettings value, $Res Function(_FocusSettings) _then) = __$FocusSettingsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'focus_minutes') int focusMinutes,@JsonKey(name: 'short_break_minutes') int shortBreakMinutes,@JsonKey(name: 'long_break_minutes') int longBreakMinutes,@JsonKey(name: 'long_break_interval') int longBreakInterval,@JsonKey(name: 'auto_log') bool autoLog,@JsonKey(name: 'default_template_id') String? defaultTemplateId
});




}
/// @nodoc
class __$FocusSettingsCopyWithImpl<$Res>
    implements _$FocusSettingsCopyWith<$Res> {
  __$FocusSettingsCopyWithImpl(this._self, this._then);

  final _FocusSettings _self;
  final $Res Function(_FocusSettings) _then;

/// Create a copy of FocusSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? focusMinutes = null,Object? shortBreakMinutes = null,Object? longBreakMinutes = null,Object? longBreakInterval = null,Object? autoLog = null,Object? defaultTemplateId = freezed,}) {
  return _then(_FocusSettings(
focusMinutes: null == focusMinutes ? _self.focusMinutes : focusMinutes // ignore: cast_nullable_to_non_nullable
as int,shortBreakMinutes: null == shortBreakMinutes ? _self.shortBreakMinutes : shortBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,longBreakMinutes: null == longBreakMinutes ? _self.longBreakMinutes : longBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,longBreakInterval: null == longBreakInterval ? _self.longBreakInterval : longBreakInterval // ignore: cast_nullable_to_non_nullable
as int,autoLog: null == autoLog ? _self.autoLog : autoLog // ignore: cast_nullable_to_non_nullable
as bool,defaultTemplateId: freezed == defaultTemplateId ? _self.defaultTemplateId : defaultTemplateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
