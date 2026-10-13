// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_stopwatch_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FocusStopwatchState {

 int get elapsedMs; bool get isRunning; int? get startTime; int? get pausedAt; String? get selectedHabitId; String? get clientSessionId;@JsonKey(includeFromJson: false, includeToJson: false) int get elapsedSeconds;@JsonKey(includeFromJson: false, includeToJson: false) SessionCelebration? get lastCelebration;
/// Create a copy of FocusStopwatchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusStopwatchStateCopyWith<FocusStopwatchState> get copyWith => _$FocusStopwatchStateCopyWithImpl<FocusStopwatchState>(this as FocusStopwatchState, _$identity);

  /// Serializes this FocusStopwatchState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusStopwatchState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusStopwatchState&&(identical(other.elapsedMs, _this.elapsedMs) || other.elapsedMs == _this.elapsedMs)&&(identical(other.isRunning, _this.isRunning) || other.isRunning == _this.isRunning)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.pausedAt, _this.pausedAt) || other.pausedAt == _this.pausedAt)&&(identical(other.selectedHabitId, _this.selectedHabitId) || other.selectedHabitId == _this.selectedHabitId)&&(identical(other.clientSessionId, _this.clientSessionId) || other.clientSessionId == _this.clientSessionId)&&(identical(other.elapsedSeconds, _this.elapsedSeconds) || other.elapsedSeconds == _this.elapsedSeconds)&&(identical(other.lastCelebration, _this.lastCelebration) || other.lastCelebration == _this.lastCelebration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusStopwatchState;
  return Object.hash(runtimeType,_this.elapsedMs,_this.isRunning,_this.startTime,_this.pausedAt,_this.selectedHabitId,_this.clientSessionId,_this.elapsedSeconds,_this.lastCelebration);
}

@override
String toString() {
  final _this = this as FocusStopwatchState;
  return 'FocusStopwatchState(elapsedMs: ${_this.elapsedMs}, isRunning: ${_this.isRunning}, startTime: ${_this.startTime}, pausedAt: ${_this.pausedAt}, selectedHabitId: ${_this.selectedHabitId}, clientSessionId: ${_this.clientSessionId}, elapsedSeconds: ${_this.elapsedSeconds}, lastCelebration: ${_this.lastCelebration})';
}


}

/// @nodoc
abstract mixin class $FocusStopwatchStateCopyWith<$Res>  {
  factory $FocusStopwatchStateCopyWith(FocusStopwatchState value, $Res Function(FocusStopwatchState) _then) = _$FocusStopwatchStateCopyWithImpl;
@useResult
$Res call({
 int elapsedMs, bool isRunning, int? startTime, int? pausedAt, String? selectedHabitId, String? clientSessionId,@JsonKey(includeFromJson: false, includeToJson: false) int elapsedSeconds,@JsonKey(includeFromJson: false, includeToJson: false) SessionCelebration? lastCelebration
});


$SessionCelebrationCopyWith<$Res>? get lastCelebration;

}
/// @nodoc
class _$FocusStopwatchStateCopyWithImpl<$Res>
    implements $FocusStopwatchStateCopyWith<$Res> {
  _$FocusStopwatchStateCopyWithImpl(this._self, this._then);

  final FocusStopwatchState _self;
  final $Res Function(FocusStopwatchState) _then;

/// Create a copy of FocusStopwatchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? elapsedMs = null,Object? isRunning = null,Object? startTime = freezed,Object? pausedAt = freezed,Object? selectedHabitId = freezed,Object? clientSessionId = freezed,Object? elapsedSeconds = null,Object? lastCelebration = freezed,}) {
  return _then(FocusStopwatchState(
elapsedMs: null == elapsedMs ? _self.elapsedMs : elapsedMs // ignore: cast_nullable_to_non_nullable
as int,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as int?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as int?,selectedHabitId: freezed == selectedHabitId ? _self.selectedHabitId : selectedHabitId // ignore: cast_nullable_to_non_nullable
as String?,clientSessionId: freezed == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String?,elapsedSeconds: null == elapsedSeconds ? _self.elapsedSeconds : elapsedSeconds // ignore: cast_nullable_to_non_nullable
as int,lastCelebration: freezed == lastCelebration ? _self.lastCelebration : lastCelebration // ignore: cast_nullable_to_non_nullable
as SessionCelebration?,
  ));
}
/// Create a copy of FocusStopwatchState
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


/// Adds pattern-matching-related methods to [FocusStopwatchState].
extension FocusStopwatchStatePatterns on FocusStopwatchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusStopwatchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusStopwatchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusStopwatchState value)  $default,){
final _that = this;
switch (_that) {
case _FocusStopwatchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusStopwatchState value)?  $default,){
final _that = this;
switch (_that) {
case _FocusStopwatchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int elapsedMs,  bool isRunning,  int? startTime,  int? pausedAt,  String? selectedHabitId,  String? clientSessionId, @JsonKey(includeFromJson: false, includeToJson: false)  int elapsedSeconds, @JsonKey(includeFromJson: false, includeToJson: false)  SessionCelebration? lastCelebration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusStopwatchState() when $default != null:
return $default(_that.elapsedMs,_that.isRunning,_that.startTime,_that.pausedAt,_that.selectedHabitId,_that.clientSessionId,_that.elapsedSeconds,_that.lastCelebration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int elapsedMs,  bool isRunning,  int? startTime,  int? pausedAt,  String? selectedHabitId,  String? clientSessionId, @JsonKey(includeFromJson: false, includeToJson: false)  int elapsedSeconds, @JsonKey(includeFromJson: false, includeToJson: false)  SessionCelebration? lastCelebration)  $default,) {final _that = this;
switch (_that) {
case _FocusStopwatchState():
return $default(_that.elapsedMs,_that.isRunning,_that.startTime,_that.pausedAt,_that.selectedHabitId,_that.clientSessionId,_that.elapsedSeconds,_that.lastCelebration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int elapsedMs,  bool isRunning,  int? startTime,  int? pausedAt,  String? selectedHabitId,  String? clientSessionId, @JsonKey(includeFromJson: false, includeToJson: false)  int elapsedSeconds, @JsonKey(includeFromJson: false, includeToJson: false)  SessionCelebration? lastCelebration)?  $default,) {final _that = this;
switch (_that) {
case _FocusStopwatchState() when $default != null:
return $default(_that.elapsedMs,_that.isRunning,_that.startTime,_that.pausedAt,_that.selectedHabitId,_that.clientSessionId,_that.elapsedSeconds,_that.lastCelebration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusStopwatchState implements FocusStopwatchState {
  const _FocusStopwatchState({this.elapsedMs = 0, this.isRunning = false, this.startTime, this.pausedAt, this.selectedHabitId, this.clientSessionId, @JsonKey(includeFromJson: false, includeToJson: false) this.elapsedSeconds = 0, @JsonKey(includeFromJson: false, includeToJson: false) this.lastCelebration});
  factory _FocusStopwatchState.fromJson(Map<String, dynamic> json) => _$FocusStopwatchStateFromJson(json);

@override@JsonKey() final  int elapsedMs;
@override@JsonKey() final  bool isRunning;
@override final  int? startTime;
@override final  int? pausedAt;
@override final  String? selectedHabitId;
@override final  String? clientSessionId;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  int elapsedSeconds;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SessionCelebration? lastCelebration;

/// Create a copy of FocusStopwatchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusStopwatchStateCopyWith<_FocusStopwatchState> get copyWith => __$FocusStopwatchStateCopyWithImpl<_FocusStopwatchState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusStopwatchStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusStopwatchState&&(identical(other.elapsedMs, elapsedMs) || other.elapsedMs == elapsedMs)&&(identical(other.isRunning, isRunning) || other.isRunning == isRunning)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.pausedAt, pausedAt) || other.pausedAt == pausedAt)&&(identical(other.selectedHabitId, selectedHabitId) || other.selectedHabitId == selectedHabitId)&&(identical(other.clientSessionId, clientSessionId) || other.clientSessionId == clientSessionId)&&(identical(other.elapsedSeconds, elapsedSeconds) || other.elapsedSeconds == elapsedSeconds)&&(identical(other.lastCelebration, lastCelebration) || other.lastCelebration == lastCelebration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,elapsedMs,isRunning,startTime,pausedAt,selectedHabitId,clientSessionId,elapsedSeconds,lastCelebration);
}

@override
String toString() {
    return 'FocusStopwatchState(elapsedMs: $elapsedMs, isRunning: $isRunning, startTime: $startTime, pausedAt: $pausedAt, selectedHabitId: $selectedHabitId, clientSessionId: $clientSessionId, elapsedSeconds: $elapsedSeconds, lastCelebration: $lastCelebration)';
}


}

/// @nodoc
abstract mixin class _$FocusStopwatchStateCopyWith<$Res> implements $FocusStopwatchStateCopyWith<$Res> {
  factory _$FocusStopwatchStateCopyWith(_FocusStopwatchState value, $Res Function(_FocusStopwatchState) _then) = __$FocusStopwatchStateCopyWithImpl;
@override @useResult
$Res call({
 int elapsedMs, bool isRunning, int? startTime, int? pausedAt, String? selectedHabitId, String? clientSessionId,@JsonKey(includeFromJson: false, includeToJson: false) int elapsedSeconds,@JsonKey(includeFromJson: false, includeToJson: false) SessionCelebration? lastCelebration
});


@override $SessionCelebrationCopyWith<$Res>? get lastCelebration;

}
/// @nodoc
class __$FocusStopwatchStateCopyWithImpl<$Res>
    implements _$FocusStopwatchStateCopyWith<$Res> {
  __$FocusStopwatchStateCopyWithImpl(this._self, this._then);

  final _FocusStopwatchState _self;
  final $Res Function(_FocusStopwatchState) _then;

/// Create a copy of FocusStopwatchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? elapsedMs = null,Object? isRunning = null,Object? startTime = freezed,Object? pausedAt = freezed,Object? selectedHabitId = freezed,Object? clientSessionId = freezed,Object? elapsedSeconds = null,Object? lastCelebration = freezed,}) {
  return _then(_FocusStopwatchState(
elapsedMs: null == elapsedMs ? _self.elapsedMs : elapsedMs // ignore: cast_nullable_to_non_nullable
as int,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as int?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as int?,selectedHabitId: freezed == selectedHabitId ? _self.selectedHabitId : selectedHabitId // ignore: cast_nullable_to_non_nullable
as String?,clientSessionId: freezed == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String?,elapsedSeconds: null == elapsedSeconds ? _self.elapsedSeconds : elapsedSeconds // ignore: cast_nullable_to_non_nullable
as int,lastCelebration: freezed == lastCelebration ? _self.lastCelebration : lastCelebration // ignore: cast_nullable_to_non_nullable
as SessionCelebration?,
  ));
}

/// Create a copy of FocusStopwatchState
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
