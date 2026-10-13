// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FocusStats {

@JsonKey(name: 'total_seconds') int get totalSeconds;@JsonKey(name: 'sessions_count') int get sessionsCount;@JsonKey(name: 'by_day') List<FocusDayStat> get byDay;@JsonKey(name: 'by_habit') List<FocusHabitStat> get byHabit;
/// Create a copy of FocusStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusStatsCopyWith<FocusStats> get copyWith => _$FocusStatsCopyWithImpl<FocusStats>(this as FocusStats, _$identity);

  /// Serializes this FocusStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusStats&&(identical(other.totalSeconds, _this.totalSeconds) || other.totalSeconds == _this.totalSeconds)&&(identical(other.sessionsCount, _this.sessionsCount) || other.sessionsCount == _this.sessionsCount)&&const DeepCollectionEquality().equals(other.byDay, _this.byDay)&&const DeepCollectionEquality().equals(other.byHabit, _this.byHabit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusStats;
  return Object.hash(runtimeType,_this.totalSeconds,_this.sessionsCount,const DeepCollectionEquality().hash(_this.byDay),const DeepCollectionEquality().hash(_this.byHabit));
}

@override
String toString() {
  final _this = this as FocusStats;
  return 'FocusStats(totalSeconds: ${_this.totalSeconds}, sessionsCount: ${_this.sessionsCount}, byDay: ${_this.byDay}, byHabit: ${_this.byHabit})';
}


}

/// @nodoc
abstract mixin class $FocusStatsCopyWith<$Res>  {
  factory $FocusStatsCopyWith(FocusStats value, $Res Function(FocusStats) _then) = _$FocusStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_seconds') int totalSeconds,@JsonKey(name: 'sessions_count') int sessionsCount,@JsonKey(name: 'by_day') List<FocusDayStat> byDay,@JsonKey(name: 'by_habit') List<FocusHabitStat> byHabit
});




}
/// @nodoc
class _$FocusStatsCopyWithImpl<$Res>
    implements $FocusStatsCopyWith<$Res> {
  _$FocusStatsCopyWithImpl(this._self, this._then);

  final FocusStats _self;
  final $Res Function(FocusStats) _then;

/// Create a copy of FocusStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalSeconds = null,Object? sessionsCount = null,Object? byDay = null,Object? byHabit = null,}) {
  return _then(FocusStats(
totalSeconds: null == totalSeconds ? _self.totalSeconds : totalSeconds // ignore: cast_nullable_to_non_nullable
as int,sessionsCount: null == sessionsCount ? _self.sessionsCount : sessionsCount // ignore: cast_nullable_to_non_nullable
as int,byDay: null == byDay ? _self.byDay : byDay // ignore: cast_nullable_to_non_nullable
as List<FocusDayStat>,byHabit: null == byHabit ? _self.byHabit : byHabit // ignore: cast_nullable_to_non_nullable
as List<FocusHabitStat>,
  ));
}

}


/// Adds pattern-matching-related methods to [FocusStats].
extension FocusStatsPatterns on FocusStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusStats value)  $default,){
final _that = this;
switch (_that) {
case _FocusStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusStats value)?  $default,){
final _that = this;
switch (_that) {
case _FocusStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_seconds')  int totalSeconds, @JsonKey(name: 'sessions_count')  int sessionsCount, @JsonKey(name: 'by_day')  List<FocusDayStat> byDay, @JsonKey(name: 'by_habit')  List<FocusHabitStat> byHabit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusStats() when $default != null:
return $default(_that.totalSeconds,_that.sessionsCount,_that.byDay,_that.byHabit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_seconds')  int totalSeconds, @JsonKey(name: 'sessions_count')  int sessionsCount, @JsonKey(name: 'by_day')  List<FocusDayStat> byDay, @JsonKey(name: 'by_habit')  List<FocusHabitStat> byHabit)  $default,) {final _that = this;
switch (_that) {
case _FocusStats():
return $default(_that.totalSeconds,_that.sessionsCount,_that.byDay,_that.byHabit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_seconds')  int totalSeconds, @JsonKey(name: 'sessions_count')  int sessionsCount, @JsonKey(name: 'by_day')  List<FocusDayStat> byDay, @JsonKey(name: 'by_habit')  List<FocusHabitStat> byHabit)?  $default,) {final _that = this;
switch (_that) {
case _FocusStats() when $default != null:
return $default(_that.totalSeconds,_that.sessionsCount,_that.byDay,_that.byHabit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusStats implements FocusStats {
  const _FocusStats({@JsonKey(name: 'total_seconds') required this.totalSeconds, @JsonKey(name: 'sessions_count') required this.sessionsCount, @JsonKey(name: 'by_day') required  List<FocusDayStat> byDay, @JsonKey(name: 'by_habit') required  List<FocusHabitStat> byHabit}): _byDay = byDay,_byHabit = byHabit;
  factory _FocusStats.fromJson(Map<String, dynamic> json) => _$FocusStatsFromJson(json);

@override@JsonKey(name: 'total_seconds') final  int totalSeconds;
@override@JsonKey(name: 'sessions_count') final  int sessionsCount;
 final  List<FocusDayStat> _byDay;
@override@JsonKey(name: 'by_day') List<FocusDayStat> get byDay {
  if (_byDay is EqualUnmodifiableListView) return _byDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byDay);
}

 final  List<FocusHabitStat> _byHabit;
@override@JsonKey(name: 'by_habit') List<FocusHabitStat> get byHabit {
  if (_byHabit is EqualUnmodifiableListView) return _byHabit;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byHabit);
}


/// Create a copy of FocusStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusStatsCopyWith<_FocusStats> get copyWith => __$FocusStatsCopyWithImpl<_FocusStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusStats&&(identical(other.totalSeconds, totalSeconds) || other.totalSeconds == totalSeconds)&&(identical(other.sessionsCount, sessionsCount) || other.sessionsCount == sessionsCount)&&const DeepCollectionEquality().equals(other.byDay, _byDay)&&const DeepCollectionEquality().equals(other.byHabit, _byHabit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalSeconds,sessionsCount,const DeepCollectionEquality().hash(_byDay),const DeepCollectionEquality().hash(_byHabit));
}

@override
String toString() {
    return 'FocusStats(totalSeconds: $totalSeconds, sessionsCount: $sessionsCount, byDay: $byDay, byHabit: $byHabit)';
}


}

/// @nodoc
abstract mixin class _$FocusStatsCopyWith<$Res> implements $FocusStatsCopyWith<$Res> {
  factory _$FocusStatsCopyWith(_FocusStats value, $Res Function(_FocusStats) _then) = __$FocusStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_seconds') int totalSeconds,@JsonKey(name: 'sessions_count') int sessionsCount,@JsonKey(name: 'by_day') List<FocusDayStat> byDay,@JsonKey(name: 'by_habit') List<FocusHabitStat> byHabit
});




}
/// @nodoc
class __$FocusStatsCopyWithImpl<$Res>
    implements _$FocusStatsCopyWith<$Res> {
  __$FocusStatsCopyWithImpl(this._self, this._then);

  final _FocusStats _self;
  final $Res Function(_FocusStats) _then;

/// Create a copy of FocusStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalSeconds = null,Object? sessionsCount = null,Object? byDay = null,Object? byHabit = null,}) {
  return _then(_FocusStats(
totalSeconds: null == totalSeconds ? _self.totalSeconds : totalSeconds // ignore: cast_nullable_to_non_nullable
as int,sessionsCount: null == sessionsCount ? _self.sessionsCount : sessionsCount // ignore: cast_nullable_to_non_nullable
as int,byDay: null == byDay ? _self._byDay : byDay // ignore: cast_nullable_to_non_nullable
as List<FocusDayStat>,byHabit: null == byHabit ? _self._byHabit : byHabit // ignore: cast_nullable_to_non_nullable
as List<FocusHabitStat>,
  ));
}


}


/// @nodoc
mixin _$FocusDayStat {

 String get date; int get seconds; int get sessions;
/// Create a copy of FocusDayStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusDayStatCopyWith<FocusDayStat> get copyWith => _$FocusDayStatCopyWithImpl<FocusDayStat>(this as FocusDayStat, _$identity);

  /// Serializes this FocusDayStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusDayStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusDayStat&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.seconds, _this.seconds) || other.seconds == _this.seconds)&&(identical(other.sessions, _this.sessions) || other.sessions == _this.sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusDayStat;
  return Object.hash(runtimeType,_this.date,_this.seconds,_this.sessions);
}

@override
String toString() {
  final _this = this as FocusDayStat;
  return 'FocusDayStat(date: ${_this.date}, seconds: ${_this.seconds}, sessions: ${_this.sessions})';
}


}

/// @nodoc
abstract mixin class $FocusDayStatCopyWith<$Res>  {
  factory $FocusDayStatCopyWith(FocusDayStat value, $Res Function(FocusDayStat) _then) = _$FocusDayStatCopyWithImpl;
@useResult
$Res call({
 String date, int seconds, int sessions
});




}
/// @nodoc
class _$FocusDayStatCopyWithImpl<$Res>
    implements $FocusDayStatCopyWith<$Res> {
  _$FocusDayStatCopyWithImpl(this._self, this._then);

  final FocusDayStat _self;
  final $Res Function(FocusDayStat) _then;

/// Create a copy of FocusDayStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? seconds = null,Object? sessions = null,}) {
  return _then(FocusDayStat(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FocusDayStat].
extension FocusDayStatPatterns on FocusDayStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusDayStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusDayStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusDayStat value)  $default,){
final _that = this;
switch (_that) {
case _FocusDayStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusDayStat value)?  $default,){
final _that = this;
switch (_that) {
case _FocusDayStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int seconds,  int sessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusDayStat() when $default != null:
return $default(_that.date,_that.seconds,_that.sessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int seconds,  int sessions)  $default,) {final _that = this;
switch (_that) {
case _FocusDayStat():
return $default(_that.date,_that.seconds,_that.sessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int seconds,  int sessions)?  $default,) {final _that = this;
switch (_that) {
case _FocusDayStat() when $default != null:
return $default(_that.date,_that.seconds,_that.sessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusDayStat implements FocusDayStat {
  const _FocusDayStat({required this.date, required this.seconds, required this.sessions});
  factory _FocusDayStat.fromJson(Map<String, dynamic> json) => _$FocusDayStatFromJson(json);

@override final  String date;
@override final  int seconds;
@override final  int sessions;

/// Create a copy of FocusDayStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusDayStatCopyWith<_FocusDayStat> get copyWith => __$FocusDayStatCopyWithImpl<_FocusDayStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusDayStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusDayStat&&(identical(other.date, date) || other.date == date)&&(identical(other.seconds, seconds) || other.seconds == seconds)&&(identical(other.sessions, sessions) || other.sessions == sessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,seconds,sessions);
}

@override
String toString() {
    return 'FocusDayStat(date: $date, seconds: $seconds, sessions: $sessions)';
}


}

/// @nodoc
abstract mixin class _$FocusDayStatCopyWith<$Res> implements $FocusDayStatCopyWith<$Res> {
  factory _$FocusDayStatCopyWith(_FocusDayStat value, $Res Function(_FocusDayStat) _then) = __$FocusDayStatCopyWithImpl;
@override @useResult
$Res call({
 String date, int seconds, int sessions
});




}
/// @nodoc
class __$FocusDayStatCopyWithImpl<$Res>
    implements _$FocusDayStatCopyWith<$Res> {
  __$FocusDayStatCopyWithImpl(this._self, this._then);

  final _FocusDayStat _self;
  final $Res Function(_FocusDayStat) _then;

/// Create a copy of FocusDayStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? seconds = null,Object? sessions = null,}) {
  return _then(_FocusDayStat(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FocusHabitStat {

@JsonKey(name: 'template_id') String? get templateId; int get seconds;
/// Create a copy of FocusHabitStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusHabitStatCopyWith<FocusHabitStat> get copyWith => _$FocusHabitStatCopyWithImpl<FocusHabitStat>(this as FocusHabitStat, _$identity);

  /// Serializes this FocusHabitStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FocusHabitStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusHabitStat&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.seconds, _this.seconds) || other.seconds == _this.seconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FocusHabitStat;
  return Object.hash(runtimeType,_this.templateId,_this.seconds);
}

@override
String toString() {
  final _this = this as FocusHabitStat;
  return 'FocusHabitStat(templateId: ${_this.templateId}, seconds: ${_this.seconds})';
}


}

/// @nodoc
abstract mixin class $FocusHabitStatCopyWith<$Res>  {
  factory $FocusHabitStatCopyWith(FocusHabitStat value, $Res Function(FocusHabitStat) _then) = _$FocusHabitStatCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'template_id') String? templateId, int seconds
});




}
/// @nodoc
class _$FocusHabitStatCopyWithImpl<$Res>
    implements $FocusHabitStatCopyWith<$Res> {
  _$FocusHabitStatCopyWithImpl(this._self, this._then);

  final FocusHabitStat _self;
  final $Res Function(FocusHabitStat) _then;

/// Create a copy of FocusHabitStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templateId = freezed,Object? seconds = null,}) {
  return _then(FocusHabitStat(
templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FocusHabitStat].
extension FocusHabitStatPatterns on FocusHabitStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusHabitStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusHabitStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusHabitStat value)  $default,){
final _that = this;
switch (_that) {
case _FocusHabitStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusHabitStat value)?  $default,){
final _that = this;
switch (_that) {
case _FocusHabitStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String? templateId,  int seconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusHabitStat() when $default != null:
return $default(_that.templateId,_that.seconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String? templateId,  int seconds)  $default,) {final _that = this;
switch (_that) {
case _FocusHabitStat():
return $default(_that.templateId,_that.seconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'template_id')  String? templateId,  int seconds)?  $default,) {final _that = this;
switch (_that) {
case _FocusHabitStat() when $default != null:
return $default(_that.templateId,_that.seconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusHabitStat implements FocusHabitStat {
  const _FocusHabitStat({@JsonKey(name: 'template_id') this.templateId, required this.seconds});
  factory _FocusHabitStat.fromJson(Map<String, dynamic> json) => _$FocusHabitStatFromJson(json);

@override@JsonKey(name: 'template_id') final  String? templateId;
@override final  int seconds;

/// Create a copy of FocusHabitStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusHabitStatCopyWith<_FocusHabitStat> get copyWith => __$FocusHabitStatCopyWithImpl<_FocusHabitStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusHabitStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusHabitStat&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.seconds, seconds) || other.seconds == seconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,templateId,seconds);
}

@override
String toString() {
    return 'FocusHabitStat(templateId: $templateId, seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class _$FocusHabitStatCopyWith<$Res> implements $FocusHabitStatCopyWith<$Res> {
  factory _$FocusHabitStatCopyWith(_FocusHabitStat value, $Res Function(_FocusHabitStat) _then) = __$FocusHabitStatCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'template_id') String? templateId, int seconds
});




}
/// @nodoc
class __$FocusHabitStatCopyWithImpl<$Res>
    implements _$FocusHabitStatCopyWith<$Res> {
  __$FocusHabitStatCopyWithImpl(this._self, this._then);

  final _FocusHabitStat _self;
  final $Res Function(_FocusHabitStat) _then;

/// Create a copy of FocusHabitStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templateId = freezed,Object? seconds = null,}) {
  return _then(_FocusHabitStat(
templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
