// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitLogCreate {

@JsonKey(name: 'template_id') String get templateId; double get value; String get date;@JsonKey(name: 'log_note') String? get logNote; LogMode get mode;@JsonKey(name: 'client_request_id') String? get clientRequestId;
/// Create a copy of HabitLogCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitLogCreateCopyWith<HabitLogCreate> get copyWith => _$HabitLogCreateCopyWithImpl<HabitLogCreate>(this as HabitLogCreate, _$identity);

  /// Serializes this HabitLogCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitLogCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitLogCreate&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.logNote, _this.logNote) || other.logNote == _this.logNote)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.clientRequestId, _this.clientRequestId) || other.clientRequestId == _this.clientRequestId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitLogCreate;
  return Object.hash(runtimeType,_this.templateId,_this.value,_this.date,_this.logNote,_this.mode,_this.clientRequestId);
}

@override
String toString() {
  final _this = this as HabitLogCreate;
  return 'HabitLogCreate(templateId: ${_this.templateId}, value: ${_this.value}, date: ${_this.date}, logNote: ${_this.logNote}, mode: ${_this.mode}, clientRequestId: ${_this.clientRequestId})';
}


}

/// @nodoc
abstract mixin class $HabitLogCreateCopyWith<$Res>  {
  factory $HabitLogCreateCopyWith(HabitLogCreate value, $Res Function(HabitLogCreate) _then) = _$HabitLogCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'template_id') String templateId, double value, String date,@JsonKey(name: 'log_note') String? logNote, LogMode mode,@JsonKey(name: 'client_request_id') String? clientRequestId
});




}
/// @nodoc
class _$HabitLogCreateCopyWithImpl<$Res>
    implements $HabitLogCreateCopyWith<$Res> {
  _$HabitLogCreateCopyWithImpl(this._self, this._then);

  final HabitLogCreate _self;
  final $Res Function(HabitLogCreate) _then;

/// Create a copy of HabitLogCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templateId = null,Object? value = null,Object? date = null,Object? logNote = freezed,Object? mode = null,Object? clientRequestId = freezed,}) {
  return _then(HabitLogCreate(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as LogMode,clientRequestId: freezed == clientRequestId ? _self.clientRequestId : clientRequestId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitLogCreate].
extension HabitLogCreatePatterns on HabitLogCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitLogCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitLogCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitLogCreate value)  $default,){
final _that = this;
switch (_that) {
case _HabitLogCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitLogCreate value)?  $default,){
final _that = this;
switch (_that) {
case _HabitLogCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId,  double value,  String date, @JsonKey(name: 'log_note')  String? logNote,  LogMode mode, @JsonKey(name: 'client_request_id')  String? clientRequestId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitLogCreate() when $default != null:
return $default(_that.templateId,_that.value,_that.date,_that.logNote,_that.mode,_that.clientRequestId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId,  double value,  String date, @JsonKey(name: 'log_note')  String? logNote,  LogMode mode, @JsonKey(name: 'client_request_id')  String? clientRequestId)  $default,) {final _that = this;
switch (_that) {
case _HabitLogCreate():
return $default(_that.templateId,_that.value,_that.date,_that.logNote,_that.mode,_that.clientRequestId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'template_id')  String templateId,  double value,  String date, @JsonKey(name: 'log_note')  String? logNote,  LogMode mode, @JsonKey(name: 'client_request_id')  String? clientRequestId)?  $default,) {final _that = this;
switch (_that) {
case _HabitLogCreate() when $default != null:
return $default(_that.templateId,_that.value,_that.date,_that.logNote,_that.mode,_that.clientRequestId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitLogCreate implements HabitLogCreate {
  const _HabitLogCreate({@JsonKey(name: 'template_id') required this.templateId, required this.value, required this.date, @JsonKey(name: 'log_note') this.logNote, this.mode = LogMode.set, @JsonKey(name: 'client_request_id') this.clientRequestId});
  factory _HabitLogCreate.fromJson(Map<String, dynamic> json) => _$HabitLogCreateFromJson(json);

@override@JsonKey(name: 'template_id') final  String templateId;
@override final  double value;
@override final  String date;
@override@JsonKey(name: 'log_note') final  String? logNote;
@override@JsonKey() final  LogMode mode;
@override@JsonKey(name: 'client_request_id') final  String? clientRequestId;

/// Create a copy of HabitLogCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitLogCreateCopyWith<_HabitLogCreate> get copyWith => __$HabitLogCreateCopyWithImpl<_HabitLogCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitLogCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitLogCreate&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.value, value) || other.value == value)&&(identical(other.date, date) || other.date == date)&&(identical(other.logNote, logNote) || other.logNote == logNote)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.clientRequestId, clientRequestId) || other.clientRequestId == clientRequestId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,templateId,value,date,logNote,mode,clientRequestId);
}

@override
String toString() {
    return 'HabitLogCreate(templateId: $templateId, value: $value, date: $date, logNote: $logNote, mode: $mode, clientRequestId: $clientRequestId)';
}


}

/// @nodoc
abstract mixin class _$HabitLogCreateCopyWith<$Res> implements $HabitLogCreateCopyWith<$Res> {
  factory _$HabitLogCreateCopyWith(_HabitLogCreate value, $Res Function(_HabitLogCreate) _then) = __$HabitLogCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'template_id') String templateId, double value, String date,@JsonKey(name: 'log_note') String? logNote, LogMode mode,@JsonKey(name: 'client_request_id') String? clientRequestId
});




}
/// @nodoc
class __$HabitLogCreateCopyWithImpl<$Res>
    implements _$HabitLogCreateCopyWith<$Res> {
  __$HabitLogCreateCopyWithImpl(this._self, this._then);

  final _HabitLogCreate _self;
  final $Res Function(_HabitLogCreate) _then;

/// Create a copy of HabitLogCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templateId = null,Object? value = null,Object? date = null,Object? logNote = freezed,Object? mode = null,Object? clientRequestId = freezed,}) {
  return _then(_HabitLogCreate(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as LogMode,clientRequestId: freezed == clientRequestId ? _self.clientRequestId : clientRequestId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HabitLogResponse {

 String get id;@JsonKey(name: 'template_id') String get templateId; double get value; String get date;@JsonKey(name: 'log_note') String? get logNote; HabitLogStatus get status;@JsonKey(name: 'logged_at') DateTime? get loggedAt; RewardSummary? get rewards;
/// Create a copy of HabitLogResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitLogResponseCopyWith<HabitLogResponse> get copyWith => _$HabitLogResponseCopyWithImpl<HabitLogResponse>(this as HabitLogResponse, _$identity);

  /// Serializes this HabitLogResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitLogResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitLogResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.logNote, _this.logNote) || other.logNote == _this.logNote)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.loggedAt, _this.loggedAt) || other.loggedAt == _this.loggedAt)&&(identical(other.rewards, _this.rewards) || other.rewards == _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitLogResponse;
  return Object.hash(runtimeType,_this.id,_this.templateId,_this.value,_this.date,_this.logNote,_this.status,_this.loggedAt,_this.rewards);
}

@override
String toString() {
  final _this = this as HabitLogResponse;
  return 'HabitLogResponse(id: ${_this.id}, templateId: ${_this.templateId}, value: ${_this.value}, date: ${_this.date}, logNote: ${_this.logNote}, status: ${_this.status}, loggedAt: ${_this.loggedAt}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $HabitLogResponseCopyWith<$Res>  {
  factory $HabitLogResponseCopyWith(HabitLogResponse value, $Res Function(HabitLogResponse) _then) = _$HabitLogResponseCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'template_id') String templateId, double value, String date,@JsonKey(name: 'log_note') String? logNote, HabitLogStatus status,@JsonKey(name: 'logged_at') DateTime? loggedAt, RewardSummary? rewards
});


$RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class _$HabitLogResponseCopyWithImpl<$Res>
    implements $HabitLogResponseCopyWith<$Res> {
  _$HabitLogResponseCopyWithImpl(this._self, this._then);

  final HabitLogResponse _self;
  final $Res Function(HabitLogResponse) _then;

/// Create a copy of HabitLogResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? templateId = null,Object? value = null,Object? date = null,Object? logNote = freezed,Object? status = null,Object? loggedAt = freezed,Object? rewards = freezed,}) {
  return _then(HabitLogResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,loggedAt: freezed == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}
/// Create a copy of HabitLogResponse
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


/// Adds pattern-matching-related methods to [HabitLogResponse].
extension HabitLogResponsePatterns on HabitLogResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitLogResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitLogResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitLogResponse value)  $default,){
final _that = this;
switch (_that) {
case _HabitLogResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitLogResponse value)?  $default,){
final _that = this;
switch (_that) {
case _HabitLogResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'template_id')  String templateId,  double value,  String date, @JsonKey(name: 'log_note')  String? logNote,  HabitLogStatus status, @JsonKey(name: 'logged_at')  DateTime? loggedAt,  RewardSummary? rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitLogResponse() when $default != null:
return $default(_that.id,_that.templateId,_that.value,_that.date,_that.logNote,_that.status,_that.loggedAt,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'template_id')  String templateId,  double value,  String date, @JsonKey(name: 'log_note')  String? logNote,  HabitLogStatus status, @JsonKey(name: 'logged_at')  DateTime? loggedAt,  RewardSummary? rewards)  $default,) {final _that = this;
switch (_that) {
case _HabitLogResponse():
return $default(_that.id,_that.templateId,_that.value,_that.date,_that.logNote,_that.status,_that.loggedAt,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'template_id')  String templateId,  double value,  String date, @JsonKey(name: 'log_note')  String? logNote,  HabitLogStatus status, @JsonKey(name: 'logged_at')  DateTime? loggedAt,  RewardSummary? rewards)?  $default,) {final _that = this;
switch (_that) {
case _HabitLogResponse() when $default != null:
return $default(_that.id,_that.templateId,_that.value,_that.date,_that.logNote,_that.status,_that.loggedAt,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitLogResponse implements HabitLogResponse {
  const _HabitLogResponse({required this.id, @JsonKey(name: 'template_id') required this.templateId, required this.value, required this.date, @JsonKey(name: 'log_note') this.logNote, required this.status, @JsonKey(name: 'logged_at') this.loggedAt, this.rewards});
  factory _HabitLogResponse.fromJson(Map<String, dynamic> json) => _$HabitLogResponseFromJson(json);

@override final  String id;
@override@JsonKey(name: 'template_id') final  String templateId;
@override final  double value;
@override final  String date;
@override@JsonKey(name: 'log_note') final  String? logNote;
@override final  HabitLogStatus status;
@override@JsonKey(name: 'logged_at') final  DateTime? loggedAt;
@override final  RewardSummary? rewards;

/// Create a copy of HabitLogResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitLogResponseCopyWith<_HabitLogResponse> get copyWith => __$HabitLogResponseCopyWithImpl<_HabitLogResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitLogResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitLogResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.value, value) || other.value == value)&&(identical(other.date, date) || other.date == date)&&(identical(other.logNote, logNote) || other.logNote == logNote)&&(identical(other.status, status) || other.status == status)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.rewards, rewards) || other.rewards == rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,templateId,value,date,logNote,status,loggedAt,rewards);
}

@override
String toString() {
    return 'HabitLogResponse(id: $id, templateId: $templateId, value: $value, date: $date, logNote: $logNote, status: $status, loggedAt: $loggedAt, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$HabitLogResponseCopyWith<$Res> implements $HabitLogResponseCopyWith<$Res> {
  factory _$HabitLogResponseCopyWith(_HabitLogResponse value, $Res Function(_HabitLogResponse) _then) = __$HabitLogResponseCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'template_id') String templateId, double value, String date,@JsonKey(name: 'log_note') String? logNote, HabitLogStatus status,@JsonKey(name: 'logged_at') DateTime? loggedAt, RewardSummary? rewards
});


@override $RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class __$HabitLogResponseCopyWithImpl<$Res>
    implements _$HabitLogResponseCopyWith<$Res> {
  __$HabitLogResponseCopyWithImpl(this._self, this._then);

  final _HabitLogResponse _self;
  final $Res Function(_HabitLogResponse) _then;

/// Create a copy of HabitLogResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? templateId = null,Object? value = null,Object? date = null,Object? logNote = freezed,Object? status = null,Object? loggedAt = freezed,Object? rewards = freezed,}) {
  return _then(_HabitLogResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,loggedAt: freezed == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}

/// Create a copy of HabitLogResponse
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


/// @nodoc
mixin _$HabitLogListItem {

 String get id;@JsonKey(name: 'template_id') String get templateId; String get date; double get value; HabitLogStatus get status;@JsonKey(name: 'log_note') String? get logNote;@JsonKey(name: 'logged_at') DateTime? get loggedAt;
/// Create a copy of HabitLogListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitLogListItemCopyWith<HabitLogListItem> get copyWith => _$HabitLogListItemCopyWithImpl<HabitLogListItem>(this as HabitLogListItem, _$identity);

  /// Serializes this HabitLogListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitLogListItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitLogListItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.logNote, _this.logNote) || other.logNote == _this.logNote)&&(identical(other.loggedAt, _this.loggedAt) || other.loggedAt == _this.loggedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitLogListItem;
  return Object.hash(runtimeType,_this.id,_this.templateId,_this.date,_this.value,_this.status,_this.logNote,_this.loggedAt);
}

@override
String toString() {
  final _this = this as HabitLogListItem;
  return 'HabitLogListItem(id: ${_this.id}, templateId: ${_this.templateId}, date: ${_this.date}, value: ${_this.value}, status: ${_this.status}, logNote: ${_this.logNote}, loggedAt: ${_this.loggedAt})';
}


}

/// @nodoc
abstract mixin class $HabitLogListItemCopyWith<$Res>  {
  factory $HabitLogListItemCopyWith(HabitLogListItem value, $Res Function(HabitLogListItem) _then) = _$HabitLogListItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'template_id') String templateId, String date, double value, HabitLogStatus status,@JsonKey(name: 'log_note') String? logNote,@JsonKey(name: 'logged_at') DateTime? loggedAt
});




}
/// @nodoc
class _$HabitLogListItemCopyWithImpl<$Res>
    implements $HabitLogListItemCopyWith<$Res> {
  _$HabitLogListItemCopyWithImpl(this._self, this._then);

  final HabitLogListItem _self;
  final $Res Function(HabitLogListItem) _then;

/// Create a copy of HabitLogListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? templateId = null,Object? date = null,Object? value = null,Object? status = null,Object? logNote = freezed,Object? loggedAt = freezed,}) {
  return _then(HabitLogListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,loggedAt: freezed == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitLogListItem].
extension HabitLogListItemPatterns on HabitLogListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitLogListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitLogListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitLogListItem value)  $default,){
final _that = this;
switch (_that) {
case _HabitLogListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitLogListItem value)?  $default,){
final _that = this;
switch (_that) {
case _HabitLogListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'template_id')  String templateId,  String date,  double value,  HabitLogStatus status, @JsonKey(name: 'log_note')  String? logNote, @JsonKey(name: 'logged_at')  DateTime? loggedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitLogListItem() when $default != null:
return $default(_that.id,_that.templateId,_that.date,_that.value,_that.status,_that.logNote,_that.loggedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'template_id')  String templateId,  String date,  double value,  HabitLogStatus status, @JsonKey(name: 'log_note')  String? logNote, @JsonKey(name: 'logged_at')  DateTime? loggedAt)  $default,) {final _that = this;
switch (_that) {
case _HabitLogListItem():
return $default(_that.id,_that.templateId,_that.date,_that.value,_that.status,_that.logNote,_that.loggedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'template_id')  String templateId,  String date,  double value,  HabitLogStatus status, @JsonKey(name: 'log_note')  String? logNote, @JsonKey(name: 'logged_at')  DateTime? loggedAt)?  $default,) {final _that = this;
switch (_that) {
case _HabitLogListItem() when $default != null:
return $default(_that.id,_that.templateId,_that.date,_that.value,_that.status,_that.logNote,_that.loggedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitLogListItem implements HabitLogListItem {
  const _HabitLogListItem({required this.id, @JsonKey(name: 'template_id') required this.templateId, required this.date, required this.value, required this.status, @JsonKey(name: 'log_note') this.logNote, @JsonKey(name: 'logged_at') this.loggedAt});
  factory _HabitLogListItem.fromJson(Map<String, dynamic> json) => _$HabitLogListItemFromJson(json);

@override final  String id;
@override@JsonKey(name: 'template_id') final  String templateId;
@override final  String date;
@override final  double value;
@override final  HabitLogStatus status;
@override@JsonKey(name: 'log_note') final  String? logNote;
@override@JsonKey(name: 'logged_at') final  DateTime? loggedAt;

/// Create a copy of HabitLogListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitLogListItemCopyWith<_HabitLogListItem> get copyWith => __$HabitLogListItemCopyWithImpl<_HabitLogListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitLogListItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitLogListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.date, date) || other.date == date)&&(identical(other.value, value) || other.value == value)&&(identical(other.status, status) || other.status == status)&&(identical(other.logNote, logNote) || other.logNote == logNote)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,templateId,date,value,status,logNote,loggedAt);
}

@override
String toString() {
    return 'HabitLogListItem(id: $id, templateId: $templateId, date: $date, value: $value, status: $status, logNote: $logNote, loggedAt: $loggedAt)';
}


}

/// @nodoc
abstract mixin class _$HabitLogListItemCopyWith<$Res> implements $HabitLogListItemCopyWith<$Res> {
  factory _$HabitLogListItemCopyWith(_HabitLogListItem value, $Res Function(_HabitLogListItem) _then) = __$HabitLogListItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'template_id') String templateId, String date, double value, HabitLogStatus status,@JsonKey(name: 'log_note') String? logNote,@JsonKey(name: 'logged_at') DateTime? loggedAt
});




}
/// @nodoc
class __$HabitLogListItemCopyWithImpl<$Res>
    implements _$HabitLogListItemCopyWith<$Res> {
  __$HabitLogListItemCopyWithImpl(this._self, this._then);

  final _HabitLogListItem _self;
  final $Res Function(_HabitLogListItem) _then;

/// Create a copy of HabitLogListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? templateId = null,Object? date = null,Object? value = null,Object? status = null,Object? logNote = freezed,Object? loggedAt = freezed,}) {
  return _then(_HabitLogListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,loggedAt: freezed == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
