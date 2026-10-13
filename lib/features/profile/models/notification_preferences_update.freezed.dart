// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_preferences_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationPreferencesUpdate {

@JsonKey(name: 'social_alerts', includeIfNull: false) bool? get socialAlerts;@JsonKey(name: 'streak_reminders', includeIfNull: false) bool? get streakReminders;
/// Create a copy of NotificationPreferencesUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPreferencesUpdateCopyWith<NotificationPreferencesUpdate> get copyWith => _$NotificationPreferencesUpdateCopyWithImpl<NotificationPreferencesUpdate>(this as NotificationPreferencesUpdate, _$identity);

  /// Serializes this NotificationPreferencesUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationPreferencesUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPreferencesUpdate&&(identical(other.socialAlerts, _this.socialAlerts) || other.socialAlerts == _this.socialAlerts)&&(identical(other.streakReminders, _this.streakReminders) || other.streakReminders == _this.streakReminders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationPreferencesUpdate;
  return Object.hash(runtimeType,_this.socialAlerts,_this.streakReminders);
}

@override
String toString() {
  final _this = this as NotificationPreferencesUpdate;
  return 'NotificationPreferencesUpdate(socialAlerts: ${_this.socialAlerts}, streakReminders: ${_this.streakReminders})';
}


}

/// @nodoc
abstract mixin class $NotificationPreferencesUpdateCopyWith<$Res>  {
  factory $NotificationPreferencesUpdateCopyWith(NotificationPreferencesUpdate value, $Res Function(NotificationPreferencesUpdate) _then) = _$NotificationPreferencesUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'social_alerts', includeIfNull: false) bool? socialAlerts,@JsonKey(name: 'streak_reminders', includeIfNull: false) bool? streakReminders
});




}
/// @nodoc
class _$NotificationPreferencesUpdateCopyWithImpl<$Res>
    implements $NotificationPreferencesUpdateCopyWith<$Res> {
  _$NotificationPreferencesUpdateCopyWithImpl(this._self, this._then);

  final NotificationPreferencesUpdate _self;
  final $Res Function(NotificationPreferencesUpdate) _then;

/// Create a copy of NotificationPreferencesUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? socialAlerts = freezed,Object? streakReminders = freezed,}) {
  return _then(NotificationPreferencesUpdate(
socialAlerts: freezed == socialAlerts ? _self.socialAlerts : socialAlerts // ignore: cast_nullable_to_non_nullable
as bool?,streakReminders: freezed == streakReminders ? _self.streakReminders : streakReminders // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationPreferencesUpdate].
extension NotificationPreferencesUpdatePatterns on NotificationPreferencesUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPreferencesUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPreferencesUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPreferencesUpdate value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPreferencesUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPreferencesUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPreferencesUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'social_alerts', includeIfNull: false)  bool? socialAlerts, @JsonKey(name: 'streak_reminders', includeIfNull: false)  bool? streakReminders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPreferencesUpdate() when $default != null:
return $default(_that.socialAlerts,_that.streakReminders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'social_alerts', includeIfNull: false)  bool? socialAlerts, @JsonKey(name: 'streak_reminders', includeIfNull: false)  bool? streakReminders)  $default,) {final _that = this;
switch (_that) {
case _NotificationPreferencesUpdate():
return $default(_that.socialAlerts,_that.streakReminders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'social_alerts', includeIfNull: false)  bool? socialAlerts, @JsonKey(name: 'streak_reminders', includeIfNull: false)  bool? streakReminders)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPreferencesUpdate() when $default != null:
return $default(_that.socialAlerts,_that.streakReminders);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationPreferencesUpdate implements NotificationPreferencesUpdate {
  const _NotificationPreferencesUpdate({@JsonKey(name: 'social_alerts', includeIfNull: false) this.socialAlerts, @JsonKey(name: 'streak_reminders', includeIfNull: false) this.streakReminders});
  factory _NotificationPreferencesUpdate.fromJson(Map<String, dynamic> json) => _$NotificationPreferencesUpdateFromJson(json);

@override@JsonKey(name: 'social_alerts', includeIfNull: false) final  bool? socialAlerts;
@override@JsonKey(name: 'streak_reminders', includeIfNull: false) final  bool? streakReminders;

/// Create a copy of NotificationPreferencesUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPreferencesUpdateCopyWith<_NotificationPreferencesUpdate> get copyWith => __$NotificationPreferencesUpdateCopyWithImpl<_NotificationPreferencesUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPreferencesUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPreferencesUpdate&&(identical(other.socialAlerts, socialAlerts) || other.socialAlerts == socialAlerts)&&(identical(other.streakReminders, streakReminders) || other.streakReminders == streakReminders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,socialAlerts,streakReminders);
}

@override
String toString() {
    return 'NotificationPreferencesUpdate(socialAlerts: $socialAlerts, streakReminders: $streakReminders)';
}


}

/// @nodoc
abstract mixin class _$NotificationPreferencesUpdateCopyWith<$Res> implements $NotificationPreferencesUpdateCopyWith<$Res> {
  factory _$NotificationPreferencesUpdateCopyWith(_NotificationPreferencesUpdate value, $Res Function(_NotificationPreferencesUpdate) _then) = __$NotificationPreferencesUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'social_alerts', includeIfNull: false) bool? socialAlerts,@JsonKey(name: 'streak_reminders', includeIfNull: false) bool? streakReminders
});




}
/// @nodoc
class __$NotificationPreferencesUpdateCopyWithImpl<$Res>
    implements _$NotificationPreferencesUpdateCopyWith<$Res> {
  __$NotificationPreferencesUpdateCopyWithImpl(this._self, this._then);

  final _NotificationPreferencesUpdate _self;
  final $Res Function(_NotificationPreferencesUpdate) _then;

/// Create a copy of NotificationPreferencesUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? socialAlerts = freezed,Object? streakReminders = freezed,}) {
  return _then(_NotificationPreferencesUpdate(
socialAlerts: freezed == socialAlerts ? _self.socialAlerts : socialAlerts // ignore: cast_nullable_to_non_nullable
as bool?,streakReminders: freezed == streakReminders ? _self.streakReminders : streakReminders // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
