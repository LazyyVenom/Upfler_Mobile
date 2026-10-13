// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FocusSessionCreate {

 FocusKind get kind; FocusMode get mode;@JsonKey(name: 'template_id') String? get templateId;@JsonKey(name: 'planned_seconds') int? get plannedSeconds;@JsonKey(name: 'duration_seconds') int get durationSeconds;@JsonKey(name: 'started_at') DateTime get startedAt;@JsonKey(name: 'ended_at') DateTime get endedAt; bool get completed;@JsonKey(name: 'log_to_habit') bool get logToHabit;@JsonKey(name: 'client_session_id') String get clientSessionId;
/// Create a copy of FocusSessionCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusSessionCreateCopyWith<FocusSessionCreate> get copyWith => _$FocusSessionCreateCopyWithImpl<FocusSessionCreate>(this as FocusSessionCreate, _$identity);

  /// Serializes this FocusSessionCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusSessionCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusSessionCreate&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.plannedSeconds, _this.plannedSeconds) || other.plannedSeconds == _this.plannedSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.logToHabit, _this.logToHabit) || other.logToHabit == _this.logToHabit)&&(identical(other.clientSessionId, _this.clientSessionId) || other.clientSessionId == _this.clientSessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusSessionCreate;
  return Object.hash(runtimeType,_this.kind,_this.mode,_this.templateId,_this.plannedSeconds,_this.durationSeconds,_this.startedAt,_this.endedAt,_this.completed,_this.logToHabit,_this.clientSessionId);
}

@override
String toString() {
  final _this = this as FocusSessionCreate;
  return 'FocusSessionCreate(kind: ${_this.kind}, mode: ${_this.mode}, templateId: ${_this.templateId}, plannedSeconds: ${_this.plannedSeconds}, durationSeconds: ${_this.durationSeconds}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, completed: ${_this.completed}, logToHabit: ${_this.logToHabit}, clientSessionId: ${_this.clientSessionId})';
}


}

/// @nodoc
abstract mixin class $FocusSessionCreateCopyWith<$Res>  {
  factory $FocusSessionCreateCopyWith(FocusSessionCreate value, $Res Function(FocusSessionCreate) _then) = _$FocusSessionCreateCopyWithImpl;
@useResult
$Res call({
 FocusKind kind, FocusMode mode,@JsonKey(name: 'template_id') String? templateId,@JsonKey(name: 'planned_seconds') int? plannedSeconds,@JsonKey(name: 'duration_seconds') int durationSeconds,@JsonKey(name: 'started_at') DateTime startedAt,@JsonKey(name: 'ended_at') DateTime endedAt, bool completed,@JsonKey(name: 'log_to_habit') bool logToHabit,@JsonKey(name: 'client_session_id') String clientSessionId
});




}
/// @nodoc
class _$FocusSessionCreateCopyWithImpl<$Res>
    implements $FocusSessionCreateCopyWith<$Res> {
  _$FocusSessionCreateCopyWithImpl(this._self, this._then);

  final FocusSessionCreate _self;
  final $Res Function(FocusSessionCreate) _then;

/// Create a copy of FocusSessionCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? mode = null,Object? templateId = freezed,Object? plannedSeconds = freezed,Object? durationSeconds = null,Object? startedAt = null,Object? endedAt = null,Object? completed = null,Object? logToHabit = null,Object? clientSessionId = null,}) {
  return _then(FocusSessionCreate(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FocusKind,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as FocusMode,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,plannedSeconds: freezed == plannedSeconds ? _self.plannedSeconds : plannedSeconds // ignore: cast_nullable_to_non_nullable
as int?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,logToHabit: null == logToHabit ? _self.logToHabit : logToHabit // ignore: cast_nullable_to_non_nullable
as bool,clientSessionId: null == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FocusSessionCreate].
extension FocusSessionCreatePatterns on FocusSessionCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusSessionCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusSessionCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusSessionCreate value)  $default,){
final _that = this;
switch (_that) {
case _FocusSessionCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusSessionCreate value)?  $default,){
final _that = this;
switch (_that) {
case _FocusSessionCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FocusKind kind,  FocusMode mode, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'planned_seconds')  int? plannedSeconds, @JsonKey(name: 'duration_seconds')  int durationSeconds, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime endedAt,  bool completed, @JsonKey(name: 'log_to_habit')  bool logToHabit, @JsonKey(name: 'client_session_id')  String clientSessionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusSessionCreate() when $default != null:
return $default(_that.kind,_that.mode,_that.templateId,_that.plannedSeconds,_that.durationSeconds,_that.startedAt,_that.endedAt,_that.completed,_that.logToHabit,_that.clientSessionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FocusKind kind,  FocusMode mode, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'planned_seconds')  int? plannedSeconds, @JsonKey(name: 'duration_seconds')  int durationSeconds, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime endedAt,  bool completed, @JsonKey(name: 'log_to_habit')  bool logToHabit, @JsonKey(name: 'client_session_id')  String clientSessionId)  $default,) {final _that = this;
switch (_that) {
case _FocusSessionCreate():
return $default(_that.kind,_that.mode,_that.templateId,_that.plannedSeconds,_that.durationSeconds,_that.startedAt,_that.endedAt,_that.completed,_that.logToHabit,_that.clientSessionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FocusKind kind,  FocusMode mode, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'planned_seconds')  int? plannedSeconds, @JsonKey(name: 'duration_seconds')  int durationSeconds, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime endedAt,  bool completed, @JsonKey(name: 'log_to_habit')  bool logToHabit, @JsonKey(name: 'client_session_id')  String clientSessionId)?  $default,) {final _that = this;
switch (_that) {
case _FocusSessionCreate() when $default != null:
return $default(_that.kind,_that.mode,_that.templateId,_that.plannedSeconds,_that.durationSeconds,_that.startedAt,_that.endedAt,_that.completed,_that.logToHabit,_that.clientSessionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusSessionCreate implements FocusSessionCreate {
  const _FocusSessionCreate({required this.kind, this.mode = FocusMode.focus, @JsonKey(name: 'template_id') this.templateId, @JsonKey(name: 'planned_seconds') this.plannedSeconds, @JsonKey(name: 'duration_seconds') required this.durationSeconds, @JsonKey(name: 'started_at') required this.startedAt, @JsonKey(name: 'ended_at') required this.endedAt, this.completed = true, @JsonKey(name: 'log_to_habit') this.logToHabit = true, @JsonKey(name: 'client_session_id') required this.clientSessionId});
  factory _FocusSessionCreate.fromJson(Map<String, dynamic> json) => _$FocusSessionCreateFromJson(json);

@override final  FocusKind kind;
@override@JsonKey() final  FocusMode mode;
@override@JsonKey(name: 'template_id') final  String? templateId;
@override@JsonKey(name: 'planned_seconds') final  int? plannedSeconds;
@override@JsonKey(name: 'duration_seconds') final  int durationSeconds;
@override@JsonKey(name: 'started_at') final  DateTime startedAt;
@override@JsonKey(name: 'ended_at') final  DateTime endedAt;
@override@JsonKey() final  bool completed;
@override@JsonKey(name: 'log_to_habit') final  bool logToHabit;
@override@JsonKey(name: 'client_session_id') final  String clientSessionId;

/// Create a copy of FocusSessionCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusSessionCreateCopyWith<_FocusSessionCreate> get copyWith => __$FocusSessionCreateCopyWithImpl<_FocusSessionCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusSessionCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusSessionCreate&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.plannedSeconds, plannedSeconds) || other.plannedSeconds == plannedSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.logToHabit, logToHabit) || other.logToHabit == logToHabit)&&(identical(other.clientSessionId, clientSessionId) || other.clientSessionId == clientSessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,mode,templateId,plannedSeconds,durationSeconds,startedAt,endedAt,completed,logToHabit,clientSessionId);
}

@override
String toString() {
    return 'FocusSessionCreate(kind: $kind, mode: $mode, templateId: $templateId, plannedSeconds: $plannedSeconds, durationSeconds: $durationSeconds, startedAt: $startedAt, endedAt: $endedAt, completed: $completed, logToHabit: $logToHabit, clientSessionId: $clientSessionId)';
}


}

/// @nodoc
abstract mixin class _$FocusSessionCreateCopyWith<$Res> implements $FocusSessionCreateCopyWith<$Res> {
  factory _$FocusSessionCreateCopyWith(_FocusSessionCreate value, $Res Function(_FocusSessionCreate) _then) = __$FocusSessionCreateCopyWithImpl;
@override @useResult
$Res call({
 FocusKind kind, FocusMode mode,@JsonKey(name: 'template_id') String? templateId,@JsonKey(name: 'planned_seconds') int? plannedSeconds,@JsonKey(name: 'duration_seconds') int durationSeconds,@JsonKey(name: 'started_at') DateTime startedAt,@JsonKey(name: 'ended_at') DateTime endedAt, bool completed,@JsonKey(name: 'log_to_habit') bool logToHabit,@JsonKey(name: 'client_session_id') String clientSessionId
});




}
/// @nodoc
class __$FocusSessionCreateCopyWithImpl<$Res>
    implements _$FocusSessionCreateCopyWith<$Res> {
  __$FocusSessionCreateCopyWithImpl(this._self, this._then);

  final _FocusSessionCreate _self;
  final $Res Function(_FocusSessionCreate) _then;

/// Create a copy of FocusSessionCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? mode = null,Object? templateId = freezed,Object? plannedSeconds = freezed,Object? durationSeconds = null,Object? startedAt = null,Object? endedAt = null,Object? completed = null,Object? logToHabit = null,Object? clientSessionId = null,}) {
  return _then(_FocusSessionCreate(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FocusKind,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as FocusMode,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,plannedSeconds: freezed == plannedSeconds ? _self.plannedSeconds : plannedSeconds // ignore: cast_nullable_to_non_nullable
as int?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,logToHabit: null == logToHabit ? _self.logToHabit : logToHabit // ignore: cast_nullable_to_non_nullable
as bool,clientSessionId: null == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FocusSessionResponse {

 String get id; FocusKind get kind; FocusMode get mode;@JsonKey(name: 'template_id') String? get templateId;@JsonKey(name: 'planned_seconds') int? get plannedSeconds;@JsonKey(name: 'duration_seconds') int get durationSeconds;@JsonKey(name: 'started_at') DateTime get startedAt;@JsonKey(name: 'ended_at') DateTime get endedAt; bool get completed;@JsonKey(name: 'habit_log_id') String? get habitLogId;@JsonKey(name: 'logged_value') double? get loggedValue;@JsonKey(name: 'client_session_id') String get clientSessionId; RewardSummary? get rewards;
/// Create a copy of FocusSessionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusSessionResponseCopyWith<FocusSessionResponse> get copyWith => _$FocusSessionResponseCopyWithImpl<FocusSessionResponse>(this as FocusSessionResponse, _$identity);

  /// Serializes this FocusSessionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusSessionResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusSessionResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.plannedSeconds, _this.plannedSeconds) || other.plannedSeconds == _this.plannedSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.habitLogId, _this.habitLogId) || other.habitLogId == _this.habitLogId)&&(identical(other.loggedValue, _this.loggedValue) || other.loggedValue == _this.loggedValue)&&(identical(other.clientSessionId, _this.clientSessionId) || other.clientSessionId == _this.clientSessionId)&&(identical(other.rewards, _this.rewards) || other.rewards == _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusSessionResponse;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.mode,_this.templateId,_this.plannedSeconds,_this.durationSeconds,_this.startedAt,_this.endedAt,_this.completed,_this.habitLogId,_this.loggedValue,_this.clientSessionId,_this.rewards);
}

@override
String toString() {
  final _this = this as FocusSessionResponse;
  return 'FocusSessionResponse(id: ${_this.id}, kind: ${_this.kind}, mode: ${_this.mode}, templateId: ${_this.templateId}, plannedSeconds: ${_this.plannedSeconds}, durationSeconds: ${_this.durationSeconds}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, completed: ${_this.completed}, habitLogId: ${_this.habitLogId}, loggedValue: ${_this.loggedValue}, clientSessionId: ${_this.clientSessionId}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $FocusSessionResponseCopyWith<$Res>  {
  factory $FocusSessionResponseCopyWith(FocusSessionResponse value, $Res Function(FocusSessionResponse) _then) = _$FocusSessionResponseCopyWithImpl;
@useResult
$Res call({
 String id, FocusKind kind, FocusMode mode,@JsonKey(name: 'template_id') String? templateId,@JsonKey(name: 'planned_seconds') int? plannedSeconds,@JsonKey(name: 'duration_seconds') int durationSeconds,@JsonKey(name: 'started_at') DateTime startedAt,@JsonKey(name: 'ended_at') DateTime endedAt, bool completed,@JsonKey(name: 'habit_log_id') String? habitLogId,@JsonKey(name: 'logged_value') double? loggedValue,@JsonKey(name: 'client_session_id') String clientSessionId, RewardSummary? rewards
});


$RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class _$FocusSessionResponseCopyWithImpl<$Res>
    implements $FocusSessionResponseCopyWith<$Res> {
  _$FocusSessionResponseCopyWithImpl(this._self, this._then);

  final FocusSessionResponse _self;
  final $Res Function(FocusSessionResponse) _then;

/// Create a copy of FocusSessionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? mode = null,Object? templateId = freezed,Object? plannedSeconds = freezed,Object? durationSeconds = null,Object? startedAt = null,Object? endedAt = null,Object? completed = null,Object? habitLogId = freezed,Object? loggedValue = freezed,Object? clientSessionId = null,Object? rewards = freezed,}) {
  return _then(FocusSessionResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FocusKind,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as FocusMode,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,plannedSeconds: freezed == plannedSeconds ? _self.plannedSeconds : plannedSeconds // ignore: cast_nullable_to_non_nullable
as int?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,habitLogId: freezed == habitLogId ? _self.habitLogId : habitLogId // ignore: cast_nullable_to_non_nullable
as String?,loggedValue: freezed == loggedValue ? _self.loggedValue : loggedValue // ignore: cast_nullable_to_non_nullable
as double?,clientSessionId: null == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}
/// Create a copy of FocusSessionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardSummaryCopyWith<$Res>? get rewards {
    if (_self.rewards == null) {
    return null;
  }

  return $RewardSummaryCopyWith<$Res>(_self.rewards!, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}
}


/// Adds pattern-matching-related methods to [FocusSessionResponse].
extension FocusSessionResponsePatterns on FocusSessionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusSessionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusSessionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusSessionResponse value)  $default,){
final _that = this;
switch (_that) {
case _FocusSessionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusSessionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FocusSessionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  FocusKind kind,  FocusMode mode, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'planned_seconds')  int? plannedSeconds, @JsonKey(name: 'duration_seconds')  int durationSeconds, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime endedAt,  bool completed, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'logged_value')  double? loggedValue, @JsonKey(name: 'client_session_id')  String clientSessionId,  RewardSummary? rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusSessionResponse() when $default != null:
return $default(_that.id,_that.kind,_that.mode,_that.templateId,_that.plannedSeconds,_that.durationSeconds,_that.startedAt,_that.endedAt,_that.completed,_that.habitLogId,_that.loggedValue,_that.clientSessionId,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  FocusKind kind,  FocusMode mode, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'planned_seconds')  int? plannedSeconds, @JsonKey(name: 'duration_seconds')  int durationSeconds, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime endedAt,  bool completed, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'logged_value')  double? loggedValue, @JsonKey(name: 'client_session_id')  String clientSessionId,  RewardSummary? rewards)  $default,) {final _that = this;
switch (_that) {
case _FocusSessionResponse():
return $default(_that.id,_that.kind,_that.mode,_that.templateId,_that.plannedSeconds,_that.durationSeconds,_that.startedAt,_that.endedAt,_that.completed,_that.habitLogId,_that.loggedValue,_that.clientSessionId,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  FocusKind kind,  FocusMode mode, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'planned_seconds')  int? plannedSeconds, @JsonKey(name: 'duration_seconds')  int durationSeconds, @JsonKey(name: 'started_at')  DateTime startedAt, @JsonKey(name: 'ended_at')  DateTime endedAt,  bool completed, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'logged_value')  double? loggedValue, @JsonKey(name: 'client_session_id')  String clientSessionId,  RewardSummary? rewards)?  $default,) {final _that = this;
switch (_that) {
case _FocusSessionResponse() when $default != null:
return $default(_that.id,_that.kind,_that.mode,_that.templateId,_that.plannedSeconds,_that.durationSeconds,_that.startedAt,_that.endedAt,_that.completed,_that.habitLogId,_that.loggedValue,_that.clientSessionId,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusSessionResponse implements FocusSessionResponse {
  const _FocusSessionResponse({required this.id, required this.kind, required this.mode, @JsonKey(name: 'template_id') this.templateId, @JsonKey(name: 'planned_seconds') this.plannedSeconds, @JsonKey(name: 'duration_seconds') required this.durationSeconds, @JsonKey(name: 'started_at') required this.startedAt, @JsonKey(name: 'ended_at') required this.endedAt, required this.completed, @JsonKey(name: 'habit_log_id') this.habitLogId, @JsonKey(name: 'logged_value') this.loggedValue, @JsonKey(name: 'client_session_id') required this.clientSessionId, this.rewards});
  factory _FocusSessionResponse.fromJson(Map<String, dynamic> json) => _$FocusSessionResponseFromJson(json);

@override final  String id;
@override final  FocusKind kind;
@override final  FocusMode mode;
@override@JsonKey(name: 'template_id') final  String? templateId;
@override@JsonKey(name: 'planned_seconds') final  int? plannedSeconds;
@override@JsonKey(name: 'duration_seconds') final  int durationSeconds;
@override@JsonKey(name: 'started_at') final  DateTime startedAt;
@override@JsonKey(name: 'ended_at') final  DateTime endedAt;
@override final  bool completed;
@override@JsonKey(name: 'habit_log_id') final  String? habitLogId;
@override@JsonKey(name: 'logged_value') final  double? loggedValue;
@override@JsonKey(name: 'client_session_id') final  String clientSessionId;
@override final  RewardSummary? rewards;

/// Create a copy of FocusSessionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusSessionResponseCopyWith<_FocusSessionResponse> get copyWith => __$FocusSessionResponseCopyWithImpl<_FocusSessionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusSessionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusSessionResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.plannedSeconds, plannedSeconds) || other.plannedSeconds == plannedSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.habitLogId, habitLogId) || other.habitLogId == habitLogId)&&(identical(other.loggedValue, loggedValue) || other.loggedValue == loggedValue)&&(identical(other.clientSessionId, clientSessionId) || other.clientSessionId == clientSessionId)&&(identical(other.rewards, rewards) || other.rewards == rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,mode,templateId,plannedSeconds,durationSeconds,startedAt,endedAt,completed,habitLogId,loggedValue,clientSessionId,rewards);
}

@override
String toString() {
    return 'FocusSessionResponse(id: $id, kind: $kind, mode: $mode, templateId: $templateId, plannedSeconds: $plannedSeconds, durationSeconds: $durationSeconds, startedAt: $startedAt, endedAt: $endedAt, completed: $completed, habitLogId: $habitLogId, loggedValue: $loggedValue, clientSessionId: $clientSessionId, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$FocusSessionResponseCopyWith<$Res> implements $FocusSessionResponseCopyWith<$Res> {
  factory _$FocusSessionResponseCopyWith(_FocusSessionResponse value, $Res Function(_FocusSessionResponse) _then) = __$FocusSessionResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, FocusKind kind, FocusMode mode,@JsonKey(name: 'template_id') String? templateId,@JsonKey(name: 'planned_seconds') int? plannedSeconds,@JsonKey(name: 'duration_seconds') int durationSeconds,@JsonKey(name: 'started_at') DateTime startedAt,@JsonKey(name: 'ended_at') DateTime endedAt, bool completed,@JsonKey(name: 'habit_log_id') String? habitLogId,@JsonKey(name: 'logged_value') double? loggedValue,@JsonKey(name: 'client_session_id') String clientSessionId, RewardSummary? rewards
});


@override $RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class __$FocusSessionResponseCopyWithImpl<$Res>
    implements _$FocusSessionResponseCopyWith<$Res> {
  __$FocusSessionResponseCopyWithImpl(this._self, this._then);

  final _FocusSessionResponse _self;
  final $Res Function(_FocusSessionResponse) _then;

/// Create a copy of FocusSessionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? mode = null,Object? templateId = freezed,Object? plannedSeconds = freezed,Object? durationSeconds = null,Object? startedAt = null,Object? endedAt = null,Object? completed = null,Object? habitLogId = freezed,Object? loggedValue = freezed,Object? clientSessionId = null,Object? rewards = freezed,}) {
  return _then(_FocusSessionResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FocusKind,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as FocusMode,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,plannedSeconds: freezed == plannedSeconds ? _self.plannedSeconds : plannedSeconds // ignore: cast_nullable_to_non_nullable
as int?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,habitLogId: freezed == habitLogId ? _self.habitLogId : habitLogId // ignore: cast_nullable_to_non_nullable
as String?,loggedValue: freezed == loggedValue ? _self.loggedValue : loggedValue // ignore: cast_nullable_to_non_nullable
as double?,clientSessionId: null == clientSessionId ? _self.clientSessionId : clientSessionId // ignore: cast_nullable_to_non_nullable
as String,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}

/// Create a copy of FocusSessionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardSummaryCopyWith<$Res>? get rewards {
    if (_self.rewards == null) {
    return null;
  }

  return $RewardSummaryCopyWith<$Res>(_self.rewards!, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}
}

// dart format on
