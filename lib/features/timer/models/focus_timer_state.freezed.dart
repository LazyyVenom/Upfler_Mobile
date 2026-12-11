// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_timer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FocusTimerState {

 FocusMode get mode; int get durationMinutes; int get timeLeftSeconds; bool get isRunning; int? get targetEndTime; int? get pausedAt; int get sessionsCompleted; DateTime? get sessionStartedAt; String? get clientSessionId; String? get selectedHabitId; bool get autoLogOnComplete;@JsonKey(includeFromJson: false, includeToJson: false) SessionCelebration? get lastCelebration;@JsonKey(includeFromJson: false, includeToJson: false) int? get lastCompletedAt;
/// Create a copy of FocusTimerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusTimerStateCopyWith<FocusTimerState> get copyWith => _$FocusTimerStateCopyWithImpl<FocusTimerState>(this as FocusTimerState, _$identity);

  /// Serializes this FocusTimerState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusTimerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusTimerState&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.timeLeftSeconds, _this.timeLeftSeconds) || other.timeLeftSeconds == _this.timeLeftSeconds)&&(identical(other.isRunning, _this.isRunning) || other.isRunning == _this.isRunning)&&(identical(other.targetEndTime, _this.targetEndTime) || other.targetEndTime == _this.targetEndTime)&&(identical(other.pausedAt, _this.pausedAt) || other.pausedAt == _this.pausedAt)&&(identical(other.sessionsCompleted, _this.sessionsCompleted) || other.sessionsCompleted == _this.sessionsCompleted)&&(identical(other.sessionStartedAt, _this.sessionStartedAt) || other.sessionStartedAt == _this.sessionStartedAt)&&(identical(other.clientSessionId, _this.clientSessionId) || other.clientSessionId == _this.clientSessionId)&&(identical(other.selectedHabitId, _this.selectedHabitId) || other.selectedHabitId == _this.selectedHabitId)&&(identical(other.autoLogOnComplete, _this.autoLogOnComplete) || other.autoLogOnComplete == _this.autoLogOnComplete)&&(identical(other.lastCelebration, _this.lastCelebration) || other.lastCelebration == _this.lastCelebration)&&(identical(other.lastCompletedAt, _this.lastCompletedAt) || other.lastCompletedAt == _this.lastCompletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusTimerState;
  return Object.hash(runtimeType,_this.mode,_this.durationMinutes,_this.timeLeftSeconds,_this.isRunning,_this.targetEndTime,_this.pausedAt,_this.sessionsCompleted,_this.sessionStartedAt,_this.clientSessionId,_this.selectedHabitId,_this.autoLogOnComplete,_this.lastCelebration,_this.lastCompletedAt);
}

@override
String toString() {
  final _this = this as FocusTimerState;
  return 'FocusTimerState(mode: ${_this.mode}, durationMinutes: ${_this.durationMinutes}, timeLeftSeconds: ${_this.timeLeftSeconds}, isRunning: ${_this.isRunning}, targetEndTime: ${_this.targetEndTime}, pausedAt: ${_this.pausedAt}, sessionsCompleted: ${_this.sessionsCompleted}, sessionStartedAt: ${_this.sessionStartedAt}, clientSessionId: ${_this.clientSessionId}, selectedHabitId: ${_this.selectedHabitId}, autoLogOnComplete: ${_this.autoLogOnComplete}, lastCelebration: ${_this.lastCelebration}, lastCompletedAt: ${_this.lastCompletedAt})';
}


}

/// @nodoc
abstract mixin class $FocusTimerStateCopyWith<$Res>  {
  factory $FocusTimerStateCopyWith(FocusTimerState value, $Res Function(FocusTimerState) _then) = _$FocusTimerStateCopyWithImpl;
@useResult
$Res call({
 FocusMode mode, int durationMinutes, int timeLeftSeconds, bool isRunning, int? targetEndTime, int? pausedAt, int sessionsCompleted, DateTime? sessionStartedAt, String? clientSessionId, String? selectedHabitId, bool autoLogOnComplete,@JsonKey(includeFromJson: false, includeToJson: false) SessionCelebration? lastCelebration,@JsonKey(includeFromJson: false, includeToJson: false) int? lastCompletedAt
});


$SessionCelebrationCopyWith<$Res>? get lastCelebration;

}
/// @nodoc
class _$FocusTimerStateCopyWithImpl<$Res>
    implements $FocusTimerStateCopyWith<$Res> {
  _$FocusTimerStateCopyWithImpl(this._self, this._then);

  final FocusTimerState _self;
  final $Res Function(FocusTimerState) _then;

/// Create a copy of FocusTimerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? durationMinutes = null,Object? timeLeftSeconds = null,Object? isRunning = null,Object? targetEndTime = freezed,Object? pausedAt = freezed,Object? sessionsCompleted = null,Object? sessionStartedAt = freezed,Object? clientSessionId = freezed,Object? selectedHabitId = freezed,Object? autoLogOnComplete = null,Object? lastCelebration = freezed,Object? lastCompletedAt = freezed,}) {
  return _then(FocusTimerState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as FocusMode,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,timeLeftSeconds: null == timeLeftSeconds ? _self.timeLeftSeconds : timeLeftSeconds // ignore: cast_nullable_to_non_nullable
as int,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,targetEndTime: freezed == targetEndTime ? _self.targetEndTime : targetEndTime // ignore: cast_nullable_to_non_nullable
as int?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as int?,sessionsCompleted: null == sessionsCompleted ? _self.sessionsCompleted : sessionsCompleted // ignore: cast_nullable_to_non_nullable
as int,sessionStartedAt: freezed == sessionStartedAt ? _self.sessionStartedAt : sessionStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clientSessionId: freezed == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String?,selectedHabitId: freezed == selectedHabitId ? _self.selectedHabitId : selectedHabitId // ignore: cast_nullable_to_non_nullable
as String?,autoLogOnComplete: null == autoLogOnComplete ? _self.autoLogOnComplete : autoLogOnComplete // ignore: cast_nullable_to_non_nullable
as bool,lastCelebration: freezed == lastCelebration ? _self.lastCelebration : lastCelebration // ignore: cast_nullable_to_non_nullable
as SessionCelebration?,lastCompletedAt: freezed == lastCompletedAt ? _self.lastCompletedAt : lastCompletedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of FocusTimerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCelebrationCopyWith<$Res>? get lastCelebration {
    if (_self.lastCelebration == null) {
    return null;
  }

  return $SessionCelebrationCopyWith<$Res>(_self.lastCelebration!, (value) {
    return _then(_self.copyWith(lastCelebration: value));
  });
}
}


/// Adds pattern-matching-related methods to [FocusTimerState].
extension FocusTimerStatePatterns on FocusTimerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusTimerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusTimerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusTimerState value)  $default,){
final _that = this;
switch (_that) {
case _FocusTimerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusTimerState value)?  $default,){
final _that = this;
switch (_that) {
case _FocusTimerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FocusMode mode,  int durationMinutes,  int timeLeftSeconds,  bool isRunning,  int? targetEndTime,  int? pausedAt,  int sessionsCompleted,  DateTime? sessionStartedAt,  String? clientSessionId,  String? selectedHabitId,  bool autoLogOnComplete, @JsonKey(includeFromJson: false, includeToJson: false)  SessionCelebration? lastCelebration, @JsonKey(includeFromJson: false, includeToJson: false)  int? lastCompletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusTimerState() when $default != null:
return $default(_that.mode,_that.durationMinutes,_that.timeLeftSeconds,_that.isRunning,_that.targetEndTime,_that.pausedAt,_that.sessionsCompleted,_that.sessionStartedAt,_that.clientSessionId,_that.selectedHabitId,_that.autoLogOnComplete,_that.lastCelebration,_that.lastCompletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FocusMode mode,  int durationMinutes,  int timeLeftSeconds,  bool isRunning,  int? targetEndTime,  int? pausedAt,  int sessionsCompleted,  DateTime? sessionStartedAt,  String? clientSessionId,  String? selectedHabitId,  bool autoLogOnComplete, @JsonKey(includeFromJson: false, includeToJson: false)  SessionCelebration? lastCelebration, @JsonKey(includeFromJson: false, includeToJson: false)  int? lastCompletedAt)  $default,) {final _that = this;
switch (_that) {
case _FocusTimerState():
return $default(_that.mode,_that.durationMinutes,_that.timeLeftSeconds,_that.isRunning,_that.targetEndTime,_that.pausedAt,_that.sessionsCompleted,_that.sessionStartedAt,_that.clientSessionId,_that.selectedHabitId,_that.autoLogOnComplete,_that.lastCelebration,_that.lastCompletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FocusMode mode,  int durationMinutes,  int timeLeftSeconds,  bool isRunning,  int? targetEndTime,  int? pausedAt,  int sessionsCompleted,  DateTime? sessionStartedAt,  String? clientSessionId,  String? selectedHabitId,  bool autoLogOnComplete, @JsonKey(includeFromJson: false, includeToJson: false)  SessionCelebration? lastCelebration, @JsonKey(includeFromJson: false, includeToJson: false)  int? lastCompletedAt)?  $default,) {final _that = this;
switch (_that) {
case _FocusTimerState() when $default != null:
return $default(_that.mode,_that.durationMinutes,_that.timeLeftSeconds,_that.isRunning,_that.targetEndTime,_that.pausedAt,_that.sessionsCompleted,_that.sessionStartedAt,_that.clientSessionId,_that.selectedHabitId,_that.autoLogOnComplete,_that.lastCelebration,_that.lastCompletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusTimerState implements FocusTimerState {
  const _FocusTimerState({this.mode = FocusMode.focus, required this.durationMinutes, required this.timeLeftSeconds, this.isRunning = false, this.targetEndTime, this.pausedAt, this.sessionsCompleted = 0, this.sessionStartedAt, this.clientSessionId, this.selectedHabitId, this.autoLogOnComplete = true, @JsonKey(includeFromJson: false, includeToJson: false) this.lastCelebration, @JsonKey(includeFromJson: false, includeToJson: false) this.lastCompletedAt});
  factory _FocusTimerState.fromJson(Map<String, dynamic> json) => _$FocusTimerStateFromJson(json);

@override@JsonKey() final  FocusMode mode;
@override final  int durationMinutes;
@override final  int timeLeftSeconds;
@override@JsonKey() final  bool isRunning;
@override final  int? targetEndTime;
@override final  int? pausedAt;
@override@JsonKey() final  int sessionsCompleted;
@override final  DateTime? sessionStartedAt;
@override final  String? clientSessionId;
@override final  String? selectedHabitId;
@override@JsonKey() final  bool autoLogOnComplete;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SessionCelebration? lastCelebration;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  int? lastCompletedAt;

/// Create a copy of FocusTimerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusTimerStateCopyWith<_FocusTimerState> get copyWith => __$FocusTimerStateCopyWithImpl<_FocusTimerState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusTimerStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusTimerState&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.timeLeftSeconds, timeLeftSeconds) || other.timeLeftSeconds == timeLeftSeconds)&&(identical(other.isRunning, isRunning) || other.isRunning == isRunning)&&(identical(other.targetEndTime, targetEndTime) || other.targetEndTime == targetEndTime)&&(identical(other.pausedAt, pausedAt) || other.pausedAt == pausedAt)&&(identical(other.sessionsCompleted, sessionsCompleted) || other.sessionsCompleted == sessionsCompleted)&&(identical(other.sessionStartedAt, sessionStartedAt) || other.sessionStartedAt == sessionStartedAt)&&(identical(other.clientSessionId, clientSessionId) || other.clientSessionId == clientSessionId)&&(identical(other.selectedHabitId, selectedHabitId) || other.selectedHabitId == selectedHabitId)&&(identical(other.autoLogOnComplete, autoLogOnComplete) || other.autoLogOnComplete == autoLogOnComplete)&&(identical(other.lastCelebration, lastCelebration) || other.lastCelebration == lastCelebration)&&(identical(other.lastCompletedAt, lastCompletedAt) || other.lastCompletedAt == lastCompletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode,durationMinutes,timeLeftSeconds,isRunning,targetEndTime,pausedAt,sessionsCompleted,sessionStartedAt,clientSessionId,selectedHabitId,autoLogOnComplete,lastCelebration,lastCompletedAt);
}

@override
String toString() {
    return 'FocusTimerState(mode: $mode, durationMinutes: $durationMinutes, timeLeftSeconds: $timeLeftSeconds, isRunning: $isRunning, targetEndTime: $targetEndTime, pausedAt: $pausedAt, sessionsCompleted: $sessionsCompleted, sessionStartedAt: $sessionStartedAt, clientSessionId: $clientSessionId, selectedHabitId: $selectedHabitId, autoLogOnComplete: $autoLogOnComplete, lastCelebration: $lastCelebration, lastCompletedAt: $lastCompletedAt)';
}


}

/// @nodoc
abstract mixin class _$FocusTimerStateCopyWith<$Res> implements $FocusTimerStateCopyWith<$Res> {
  factory _$FocusTimerStateCopyWith(_FocusTimerState value, $Res Function(_FocusTimerState) _then) = __$FocusTimerStateCopyWithImpl;
@override @useResult
$Res call({
 FocusMode mode, int durationMinutes, int timeLeftSeconds, bool isRunning, int? targetEndTime, int? pausedAt, int sessionsCompleted, DateTime? sessionStartedAt, String? clientSessionId, String? selectedHabitId, bool autoLogOnComplete,@JsonKey(includeFromJson: false, includeToJson: false) SessionCelebration? lastCelebration,@JsonKey(includeFromJson: false, includeToJson: false) int? lastCompletedAt
});


@override $SessionCelebrationCopyWith<$Res>? get lastCelebration;

}
/// @nodoc
class __$FocusTimerStateCopyWithImpl<$Res>
    implements _$FocusTimerStateCopyWith<$Res> {
  __$FocusTimerStateCopyWithImpl(this._self, this._then);

  final _FocusTimerState _self;
  final $Res Function(_FocusTimerState) _then;

/// Create a copy of FocusTimerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? durationMinutes = null,Object? timeLeftSeconds = null,Object? isRunning = null,Object? targetEndTime = freezed,Object? pausedAt = freezed,Object? sessionsCompleted = null,Object? sessionStartedAt = freezed,Object? clientSessionId = freezed,Object? selectedHabitId = freezed,Object? autoLogOnComplete = null,Object? lastCelebration = freezed,Object? lastCompletedAt = freezed,}) {
  return _then(_FocusTimerState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as FocusMode,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,timeLeftSeconds: null == timeLeftSeconds ? _self.timeLeftSeconds : timeLeftSeconds // ignore: cast_nullable_to_non_nullable
as int,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,targetEndTime: freezed == targetEndTime ? _self.targetEndTime : targetEndTime // ignore: cast_nullable_to_non_nullable
as int?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as int?,sessionsCompleted: null == sessionsCompleted ? _self.sessionsCompleted : sessionsCompleted // ignore: cast_nullable_to_non_nullable
as int,sessionStartedAt: freezed == sessionStartedAt ? _self.sessionStartedAt : sessionStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clientSessionId: freezed == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String?,selectedHabitId: freezed == selectedHabitId ? _self.selectedHabitId : selectedHabitId // ignore: cast_nullable_to_non_nullable
as String?,autoLogOnComplete: null == autoLogOnComplete ? _self.autoLogOnComplete : autoLogOnComplete // ignore: cast_nullable_to_non_nullable
as bool,lastCelebration: freezed == lastCelebration ? _self.lastCelebration : lastCelebration // ignore: cast_nullable_to_non_nullable
as SessionCelebration?,lastCompletedAt: freezed == lastCompletedAt ? _self.lastCompletedAt : lastCompletedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of FocusTimerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCelebrationCopyWith<$Res>? get lastCelebration {
    if (_self.lastCelebration == null) {
    return null;
  }

  return $SessionCelebrationCopyWith<$Res>(_self.lastCelebration!, (value) {
    return _then(_self.copyWith(lastCelebration: value));
  });
}
}

// dart format on
