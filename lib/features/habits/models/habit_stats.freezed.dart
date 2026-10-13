// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitDayStat {

 double get value; HabitLogStatus get status;
/// Create a copy of HabitDayStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitDayStatCopyWith<HabitDayStat> get copyWith => _$HabitDayStatCopyWithImpl<HabitDayStat>(this as HabitDayStat, _$identity);

  /// Serializes this HabitDayStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitDayStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDayStat&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitDayStat;
  return Object.hash(runtimeType,_this.value,_this.status);
}

@override
String toString() {
  final _this = this as HabitDayStat;
  return 'HabitDayStat(value: ${_this.value}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $HabitDayStatCopyWith<$Res>  {
  factory $HabitDayStatCopyWith(HabitDayStat value, $Res Function(HabitDayStat) _then) = _$HabitDayStatCopyWithImpl;
@useResult
$Res call({
 double value, HabitLogStatus status
});




}
/// @nodoc
class _$HabitDayStatCopyWithImpl<$Res>
    implements $HabitDayStatCopyWith<$Res> {
  _$HabitDayStatCopyWithImpl(this._self, this._then);

  final HabitDayStat _self;
  final $Res Function(HabitDayStat) _then;

/// Create a copy of HabitDayStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? status = null,}) {
  return _then(HabitDayStat(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitDayStat].
extension HabitDayStatPatterns on HabitDayStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitDayStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitDayStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitDayStat value)  $default,){
final _that = this;
switch (_that) {
case _HabitDayStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitDayStat value)?  $default,){
final _that = this;
switch (_that) {
case _HabitDayStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  HabitLogStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitDayStat() when $default != null:
return $default(_that.value,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  HabitLogStatus status)  $default,) {final _that = this;
switch (_that) {
case _HabitDayStat():
return $default(_that.value,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  HabitLogStatus status)?  $default,) {final _that = this;
switch (_that) {
case _HabitDayStat() when $default != null:
return $default(_that.value,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitDayStat implements HabitDayStat {
  const _HabitDayStat({required this.value, required this.status});
  factory _HabitDayStat.fromJson(Map<String, dynamic> json) => _$HabitDayStatFromJson(json);

@override final  double value;
@override final  HabitLogStatus status;

/// Create a copy of HabitDayStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitDayStatCopyWith<_HabitDayStat> get copyWith => __$HabitDayStatCopyWithImpl<_HabitDayStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitDayStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitDayStat&&(identical(other.value, value) || other.value == value)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,status);
}

@override
String toString() {
    return 'HabitDayStat(value: $value, status: $status)';
}


}

/// @nodoc
abstract mixin class _$HabitDayStatCopyWith<$Res> implements $HabitDayStatCopyWith<$Res> {
  factory _$HabitDayStatCopyWith(_HabitDayStat value, $Res Function(_HabitDayStat) _then) = __$HabitDayStatCopyWithImpl;
@override @useResult
$Res call({
 double value, HabitLogStatus status
});




}
/// @nodoc
class __$HabitDayStatCopyWithImpl<$Res>
    implements _$HabitDayStatCopyWith<$Res> {
  __$HabitDayStatCopyWithImpl(this._self, this._then);

  final _HabitDayStat _self;
  final $Res Function(_HabitDayStat) _then;

/// Create a copy of HabitDayStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? status = null,}) {
  return _then(_HabitDayStat(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,
  ));
}


}


/// @nodoc
mixin _$HabitStats {

@JsonKey(name: 'habit_id') String get habitId;@JsonKey(name: 'start_date') String get startDate;@JsonKey(name: 'end_date') String get endDate; Map<String, double> get data; Map<String, HabitDayStat> get days;@JsonKey(name: 'total_count') int get totalCount; int get streak;@JsonKey(name: 'longest_streak') int get longestStreak;@JsonKey(name: 'completion_rate') double get completionRate;@JsonKey(name: 'target_value') double get targetValue;@JsonKey(name: 'target_type') TargetType get targetType;@JsonKey(name: 'unit_abbreviation') String? get unitAbbreviation;
/// Create a copy of HabitStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitStatsCopyWith<HabitStats> get copyWith => _$HabitStatsCopyWithImpl<HabitStats>(this as HabitStats, _$identity);

  /// Serializes this HabitStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitStats&&(identical(other.habitId, _this.habitId) || other.habitId == _this.habitId)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&const DeepCollectionEquality().equals(other.data, _this.data)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.longestStreak, _this.longestStreak) || other.longestStreak == _this.longestStreak)&&(identical(other.completionRate, _this.completionRate) || other.completionRate == _this.completionRate)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.targetType, _this.targetType) || other.targetType == _this.targetType)&&(identical(other.unitAbbreviation, _this.unitAbbreviation) || other.unitAbbreviation == _this.unitAbbreviation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitStats;
  return Object.hash(runtimeType,_this.habitId,_this.startDate,_this.endDate,const DeepCollectionEquality().hash(_this.data),const DeepCollectionEquality().hash(_this.days),_this.totalCount,_this.streak,_this.longestStreak,_this.completionRate,_this.targetValue,_this.targetType,_this.unitAbbreviation);
}

@override
String toString() {
  final _this = this as HabitStats;
  return 'HabitStats(habitId: ${_this.habitId}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, data: ${_this.data}, days: ${_this.days}, totalCount: ${_this.totalCount}, streak: ${_this.streak}, longestStreak: ${_this.longestStreak}, completionRate: ${_this.completionRate}, targetValue: ${_this.targetValue}, targetType: ${_this.targetType}, unitAbbreviation: ${_this.unitAbbreviation})';
}


}

/// @nodoc
abstract mixin class $HabitStatsCopyWith<$Res>  {
  factory $HabitStatsCopyWith(HabitStats value, $Res Function(HabitStats) _then) = _$HabitStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'habit_id') String habitId,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate, Map<String, double> data, Map<String, HabitDayStat> days,@JsonKey(name: 'total_count') int totalCount, int streak,@JsonKey(name: 'longest_streak') int longestStreak,@JsonKey(name: 'completion_rate') double completionRate,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'target_type') TargetType targetType,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation
});




}
/// @nodoc
class _$HabitStatsCopyWithImpl<$Res>
    implements $HabitStatsCopyWith<$Res> {
  _$HabitStatsCopyWithImpl(this._self, this._then);

  final HabitStats _self;
  final $Res Function(HabitStats) _then;

/// Create a copy of HabitStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = null,Object? startDate = null,Object? endDate = null,Object? data = null,Object? days = null,Object? totalCount = null,Object? streak = null,Object? longestStreak = null,Object? completionRate = null,Object? targetValue = null,Object? targetType = null,Object? unitAbbreviation = freezed,}) {
  return _then(HabitStats(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, double>,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Map<String, HabitDayStat>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,completionRate: null == completionRate ? _self.completionRate : completionRate // ignore: cast_nullable_to_non_nullable
as double,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitStats].
extension HabitStatsPatterns on HabitStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitStats value)  $default,){
final _that = this;
switch (_that) {
case _HabitStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitStats value)?  $default,){
final _that = this;
switch (_that) {
case _HabitStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'habit_id')  String habitId, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  Map<String, double> data,  Map<String, HabitDayStat> days, @JsonKey(name: 'total_count')  int totalCount,  int streak, @JsonKey(name: 'longest_streak')  int longestStreak, @JsonKey(name: 'completion_rate')  double completionRate, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitStats() when $default != null:
return $default(_that.habitId,_that.startDate,_that.endDate,_that.data,_that.days,_that.totalCount,_that.streak,_that.longestStreak,_that.completionRate,_that.targetValue,_that.targetType,_that.unitAbbreviation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'habit_id')  String habitId, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  Map<String, double> data,  Map<String, HabitDayStat> days, @JsonKey(name: 'total_count')  int totalCount,  int streak, @JsonKey(name: 'longest_streak')  int longestStreak, @JsonKey(name: 'completion_rate')  double completionRate, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation)  $default,) {final _that = this;
switch (_that) {
case _HabitStats():
return $default(_that.habitId,_that.startDate,_that.endDate,_that.data,_that.days,_that.totalCount,_that.streak,_that.longestStreak,_that.completionRate,_that.targetValue,_that.targetType,_that.unitAbbreviation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'habit_id')  String habitId, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  Map<String, double> data,  Map<String, HabitDayStat> days, @JsonKey(name: 'total_count')  int totalCount,  int streak, @JsonKey(name: 'longest_streak')  int longestStreak, @JsonKey(name: 'completion_rate')  double completionRate, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation)?  $default,) {final _that = this;
switch (_that) {
case _HabitStats() when $default != null:
return $default(_that.habitId,_that.startDate,_that.endDate,_that.data,_that.days,_that.totalCount,_that.streak,_that.longestStreak,_that.completionRate,_that.targetValue,_that.targetType,_that.unitAbbreviation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitStats implements HabitStats {
  const _HabitStats({@JsonKey(name: 'habit_id') required this.habitId, @JsonKey(name: 'start_date') required this.startDate, @JsonKey(name: 'end_date') required this.endDate, required  Map<String, double> data, required  Map<String, HabitDayStat> days, @JsonKey(name: 'total_count') required this.totalCount, required this.streak, @JsonKey(name: 'longest_streak') required this.longestStreak, @JsonKey(name: 'completion_rate') required this.completionRate, @JsonKey(name: 'target_value') required this.targetValue, @JsonKey(name: 'target_type') required this.targetType, @JsonKey(name: 'unit_abbreviation') this.unitAbbreviation}): _data = data,_days = days;
  factory _HabitStats.fromJson(Map<String, dynamic> json) => _$HabitStatsFromJson(json);

@override@JsonKey(name: 'habit_id') final  String habitId;
@override@JsonKey(name: 'start_date') final  String startDate;
@override@JsonKey(name: 'end_date') final  String endDate;
 final  Map<String, double> _data;
@override Map<String, double> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}

 final  Map<String, HabitDayStat> _days;
@override Map<String, HabitDayStat> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}

@override@JsonKey(name: 'total_count') final  int totalCount;
@override final  int streak;
@override@JsonKey(name: 'longest_streak') final  int longestStreak;
@override@JsonKey(name: 'completion_rate') final  double completionRate;
@override@JsonKey(name: 'target_value') final  double targetValue;
@override@JsonKey(name: 'target_type') final  TargetType targetType;
@override@JsonKey(name: 'unit_abbreviation') final  String? unitAbbreviation;

/// Create a copy of HabitStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitStatsCopyWith<_HabitStats> get copyWith => __$HabitStatsCopyWithImpl<_HabitStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitStats&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&const DeepCollectionEquality().equals(other.data, _data)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&(identical(other.completionRate, completionRate) || other.completionRate == completionRate)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.unitAbbreviation, unitAbbreviation) || other.unitAbbreviation == unitAbbreviation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,habitId,startDate,endDate,const DeepCollectionEquality().hash(_data),const DeepCollectionEquality().hash(_days),totalCount,streak,longestStreak,completionRate,targetValue,targetType,unitAbbreviation);
}

@override
String toString() {
    return 'HabitStats(habitId: $habitId, startDate: $startDate, endDate: $endDate, data: $data, days: $days, totalCount: $totalCount, streak: $streak, longestStreak: $longestStreak, completionRate: $completionRate, targetValue: $targetValue, targetType: $targetType, unitAbbreviation: $unitAbbreviation)';
}


}

/// @nodoc
abstract mixin class _$HabitStatsCopyWith<$Res> implements $HabitStatsCopyWith<$Res> {
  factory _$HabitStatsCopyWith(_HabitStats value, $Res Function(_HabitStats) _then) = __$HabitStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'habit_id') String habitId,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate, Map<String, double> data, Map<String, HabitDayStat> days,@JsonKey(name: 'total_count') int totalCount, int streak,@JsonKey(name: 'longest_streak') int longestStreak,@JsonKey(name: 'completion_rate') double completionRate,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'target_type') TargetType targetType,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation
});




}
/// @nodoc
class __$HabitStatsCopyWithImpl<$Res>
    implements _$HabitStatsCopyWith<$Res> {
  __$HabitStatsCopyWithImpl(this._self, this._then);

  final _HabitStats _self;
  final $Res Function(_HabitStats) _then;

/// Create a copy of HabitStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? startDate = null,Object? endDate = null,Object? data = null,Object? days = null,Object? totalCount = null,Object? streak = null,Object? longestStreak = null,Object? completionRate = null,Object? targetValue = null,Object? targetType = null,Object? unitAbbreviation = freezed,}) {
  return _then(_HabitStats(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, double>,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Map<String, HabitDayStat>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,completionRate: null == completionRate ? _self.completionRate : completionRate // ignore: cast_nullable_to_non_nullable
as double,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
