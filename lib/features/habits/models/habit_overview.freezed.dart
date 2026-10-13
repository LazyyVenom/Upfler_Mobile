// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitOverview {

@JsonKey(name: 'start_date') String get startDate;@JsonKey(name: 'end_date') String get endDate; List<OverviewHabit> get habits;@JsonKey(name: 'daily_summary') List<OverviewDailySummary> get dailySummary; OverviewToday get today;
/// Create a copy of HabitOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitOverviewCopyWith<HabitOverview> get copyWith => _$HabitOverviewCopyWithImpl<HabitOverview>(this as HabitOverview, _$identity);

  /// Serializes this HabitOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitOverview&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&const DeepCollectionEquality().equals(other.habits, _this.habits)&&const DeepCollectionEquality().equals(other.dailySummary, _this.dailySummary)&&(identical(other.today, _this.today) || other.today == _this.today));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitOverview;
  return Object.hash(runtimeType,_this.startDate,_this.endDate,const DeepCollectionEquality().hash(_this.habits),const DeepCollectionEquality().hash(_this.dailySummary),_this.today);
}

@override
String toString() {
  final _this = this as HabitOverview;
  return 'HabitOverview(startDate: ${_this.startDate}, endDate: ${_this.endDate}, habits: ${_this.habits}, dailySummary: ${_this.dailySummary}, today: ${_this.today})';
}


}

/// @nodoc
abstract mixin class $HabitOverviewCopyWith<$Res>  {
  factory $HabitOverviewCopyWith(HabitOverview value, $Res Function(HabitOverview) _then) = _$HabitOverviewCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate, List<OverviewHabit> habits,@JsonKey(name: 'daily_summary') List<OverviewDailySummary> dailySummary, OverviewToday today
});


$OverviewTodayCopyWith<$Res> get today;

}
/// @nodoc
class _$HabitOverviewCopyWithImpl<$Res>
    implements $HabitOverviewCopyWith<$Res> {
  _$HabitOverviewCopyWithImpl(this._self, this._then);

  final HabitOverview _self;
  final $Res Function(HabitOverview) _then;

/// Create a copy of HabitOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startDate = null,Object? endDate = null,Object? habits = null,Object? dailySummary = null,Object? today = null,}) {
  return _then(HabitOverview(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<OverviewHabit>,dailySummary: null == dailySummary ? _self.dailySummary : dailySummary // ignore: cast_nullable_to_non_nullable
as List<OverviewDailySummary>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as OverviewToday,
  ));
}
/// Create a copy of HabitOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewTodayCopyWith<$Res> get today {
  
  return $OverviewTodayCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitOverview].
extension HabitOverviewPatterns on HabitOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitOverview value)  $default,){
final _that = this;
switch (_that) {
case _HabitOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitOverview value)?  $default,){
final _that = this;
switch (_that) {
case _HabitOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  List<OverviewHabit> habits, @JsonKey(name: 'daily_summary')  List<OverviewDailySummary> dailySummary,  OverviewToday today)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitOverview() when $default != null:
return $default(_that.startDate,_that.endDate,_that.habits,_that.dailySummary,_that.today);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  List<OverviewHabit> habits, @JsonKey(name: 'daily_summary')  List<OverviewDailySummary> dailySummary,  OverviewToday today)  $default,) {final _that = this;
switch (_that) {
case _HabitOverview():
return $default(_that.startDate,_that.endDate,_that.habits,_that.dailySummary,_that.today);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate,  List<OverviewHabit> habits, @JsonKey(name: 'daily_summary')  List<OverviewDailySummary> dailySummary,  OverviewToday today)?  $default,) {final _that = this;
switch (_that) {
case _HabitOverview() when $default != null:
return $default(_that.startDate,_that.endDate,_that.habits,_that.dailySummary,_that.today);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitOverview implements HabitOverview {
  const _HabitOverview({@JsonKey(name: 'start_date') required this.startDate, @JsonKey(name: 'end_date') required this.endDate, required  List<OverviewHabit> habits, @JsonKey(name: 'daily_summary') required  List<OverviewDailySummary> dailySummary, required this.today}): _habits = habits,_dailySummary = dailySummary;
  factory _HabitOverview.fromJson(Map<String, dynamic> json) => _$HabitOverviewFromJson(json);

@override@JsonKey(name: 'start_date') final  String startDate;
@override@JsonKey(name: 'end_date') final  String endDate;
 final  List<OverviewHabit> _habits;
@override List<OverviewHabit> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}

 final  List<OverviewDailySummary> _dailySummary;
@override@JsonKey(name: 'daily_summary') List<OverviewDailySummary> get dailySummary {
  if (_dailySummary is EqualUnmodifiableListView) return _dailySummary;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailySummary);
}

@override final  OverviewToday today;

/// Create a copy of HabitOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitOverviewCopyWith<_HabitOverview> get copyWith => __$HabitOverviewCopyWithImpl<_HabitOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitOverview&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&const DeepCollectionEquality().equals(other.habits, _habits)&&const DeepCollectionEquality().equals(other.dailySummary, _dailySummary)&&(identical(other.today, today) || other.today == today));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startDate,endDate,const DeepCollectionEquality().hash(_habits),const DeepCollectionEquality().hash(_dailySummary),today);
}

@override
String toString() {
    return 'HabitOverview(startDate: $startDate, endDate: $endDate, habits: $habits, dailySummary: $dailySummary, today: $today)';
}


}

/// @nodoc
abstract mixin class _$HabitOverviewCopyWith<$Res> implements $HabitOverviewCopyWith<$Res> {
  factory _$HabitOverviewCopyWith(_HabitOverview value, $Res Function(_HabitOverview) _then) = __$HabitOverviewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate, List<OverviewHabit> habits,@JsonKey(name: 'daily_summary') List<OverviewDailySummary> dailySummary, OverviewToday today
});


@override $OverviewTodayCopyWith<$Res> get today;

}
/// @nodoc
class __$HabitOverviewCopyWithImpl<$Res>
    implements _$HabitOverviewCopyWith<$Res> {
  __$HabitOverviewCopyWithImpl(this._self, this._then);

  final _HabitOverview _self;
  final $Res Function(_HabitOverview) _then;

/// Create a copy of HabitOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startDate = null,Object? endDate = null,Object? habits = null,Object? dailySummary = null,Object? today = null,}) {
  return _then(_HabitOverview(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<OverviewHabit>,dailySummary: null == dailySummary ? _self._dailySummary : dailySummary // ignore: cast_nullable_to_non_nullable
as List<OverviewDailySummary>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as OverviewToday,
  ));
}

/// Create a copy of HabitOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewTodayCopyWith<$Res> get today {
  
  return $OverviewTodayCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}
}


/// @nodoc
mixin _$OverviewHabit {

@JsonKey(name: 'template_id') String get templateId; String get name;@JsonKey(name: 'unit_abbreviation') String? get unitAbbreviation;@JsonKey(name: 'target_value') double get targetValue;@JsonKey(name: 'target_type') TargetType get targetType; int get streak;@JsonKey(name: 'longest_streak') int get longestStreak; List<OverviewDay> get days;
/// Create a copy of OverviewHabit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewHabitCopyWith<OverviewHabit> get copyWith => _$OverviewHabitCopyWithImpl<OverviewHabit>(this as OverviewHabit, _$identity);

  /// Serializes this OverviewHabit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewHabit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewHabit&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unitAbbreviation, _this.unitAbbreviation) || other.unitAbbreviation == _this.unitAbbreviation)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.targetType, _this.targetType) || other.targetType == _this.targetType)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.longestStreak, _this.longestStreak) || other.longestStreak == _this.longestStreak)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewHabit;
  return Object.hash(runtimeType,_this.templateId,_this.name,_this.unitAbbreviation,_this.targetValue,_this.targetType,_this.streak,_this.longestStreak,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as OverviewHabit;
  return 'OverviewHabit(templateId: ${_this.templateId}, name: ${_this.name}, unitAbbreviation: ${_this.unitAbbreviation}, targetValue: ${_this.targetValue}, targetType: ${_this.targetType}, streak: ${_this.streak}, longestStreak: ${_this.longestStreak}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $OverviewHabitCopyWith<$Res>  {
  factory $OverviewHabitCopyWith(OverviewHabit value, $Res Function(OverviewHabit) _then) = _$OverviewHabitCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'template_id') String templateId, String name,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'target_type') TargetType targetType, int streak,@JsonKey(name: 'longest_streak') int longestStreak, List<OverviewDay> days
});




}
/// @nodoc
class _$OverviewHabitCopyWithImpl<$Res>
    implements $OverviewHabitCopyWith<$Res> {
  _$OverviewHabitCopyWithImpl(this._self, this._then);

  final OverviewHabit _self;
  final $Res Function(OverviewHabit) _then;

/// Create a copy of OverviewHabit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templateId = null,Object? name = null,Object? unitAbbreviation = freezed,Object? targetValue = null,Object? targetType = null,Object? streak = null,Object? longestStreak = null,Object? days = null,}) {
  return _then(OverviewHabit(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<OverviewDay>,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewHabit].
extension OverviewHabitPatterns on OverviewHabit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewHabit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewHabit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewHabit value)  $default,){
final _that = this;
switch (_that) {
case _OverviewHabit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewHabit value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewHabit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId,  String name, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType,  int streak, @JsonKey(name: 'longest_streak')  int longestStreak,  List<OverviewDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewHabit() when $default != null:
return $default(_that.templateId,_that.name,_that.unitAbbreviation,_that.targetValue,_that.targetType,_that.streak,_that.longestStreak,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId,  String name, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType,  int streak, @JsonKey(name: 'longest_streak')  int longestStreak,  List<OverviewDay> days)  $default,) {final _that = this;
switch (_that) {
case _OverviewHabit():
return $default(_that.templateId,_that.name,_that.unitAbbreviation,_that.targetValue,_that.targetType,_that.streak,_that.longestStreak,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'template_id')  String templateId,  String name, @JsonKey(name: 'unit_abbreviation')  String? unitAbbreviation, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType,  int streak, @JsonKey(name: 'longest_streak')  int longestStreak,  List<OverviewDay> days)?  $default,) {final _that = this;
switch (_that) {
case _OverviewHabit() when $default != null:
return $default(_that.templateId,_that.name,_that.unitAbbreviation,_that.targetValue,_that.targetType,_that.streak,_that.longestStreak,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewHabit implements OverviewHabit {
  const _OverviewHabit({@JsonKey(name: 'template_id') required this.templateId, required this.name, @JsonKey(name: 'unit_abbreviation') this.unitAbbreviation, @JsonKey(name: 'target_value') required this.targetValue, @JsonKey(name: 'target_type') required this.targetType, required this.streak, @JsonKey(name: 'longest_streak') required this.longestStreak, required  List<OverviewDay> days}): _days = days;
  factory _OverviewHabit.fromJson(Map<String, dynamic> json) => _$OverviewHabitFromJson(json);

@override@JsonKey(name: 'template_id') final  String templateId;
@override final  String name;
@override@JsonKey(name: 'unit_abbreviation') final  String? unitAbbreviation;
@override@JsonKey(name: 'target_value') final  double targetValue;
@override@JsonKey(name: 'target_type') final  TargetType targetType;
@override final  int streak;
@override@JsonKey(name: 'longest_streak') final  int longestStreak;
 final  List<OverviewDay> _days;
@override List<OverviewDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of OverviewHabit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewHabitCopyWith<_OverviewHabit> get copyWith => __$OverviewHabitCopyWithImpl<_OverviewHabit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewHabitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewHabit&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitAbbreviation, unitAbbreviation) || other.unitAbbreviation == unitAbbreviation)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,templateId,name,unitAbbreviation,targetValue,targetType,streak,longestStreak,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'OverviewHabit(templateId: $templateId, name: $name, unitAbbreviation: $unitAbbreviation, targetValue: $targetValue, targetType: $targetType, streak: $streak, longestStreak: $longestStreak, days: $days)';
}


}

/// @nodoc
abstract mixin class _$OverviewHabitCopyWith<$Res> implements $OverviewHabitCopyWith<$Res> {
  factory _$OverviewHabitCopyWith(_OverviewHabit value, $Res Function(_OverviewHabit) _then) = __$OverviewHabitCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'template_id') String templateId, String name,@JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'target_type') TargetType targetType, int streak,@JsonKey(name: 'longest_streak') int longestStreak, List<OverviewDay> days
});




}
/// @nodoc
class __$OverviewHabitCopyWithImpl<$Res>
    implements _$OverviewHabitCopyWith<$Res> {
  __$OverviewHabitCopyWithImpl(this._self, this._then);

  final _OverviewHabit _self;
  final $Res Function(_OverviewHabit) _then;

/// Create a copy of OverviewHabit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templateId = null,Object? name = null,Object? unitAbbreviation = freezed,Object? targetValue = null,Object? targetType = null,Object? streak = null,Object? longestStreak = null,Object? days = null,}) {
  return _then(_OverviewHabit(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitAbbreviation: freezed == unitAbbreviation ? _self.unitAbbreviation : unitAbbreviation // ignore: cast_nullable_to_non_nullable
as String?,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<OverviewDay>,
  ));
}


}


/// @nodoc
mixin _$OverviewDay {

 String get date; double get value; HabitLogStatus get status;
/// Create a copy of OverviewDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewDayCopyWith<OverviewDay> get copyWith => _$OverviewDayCopyWithImpl<OverviewDay>(this as OverviewDay, _$identity);

  /// Serializes this OverviewDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewDay;
  return Object.hash(runtimeType,_this.date,_this.value,_this.status);
}

@override
String toString() {
  final _this = this as OverviewDay;
  return 'OverviewDay(date: ${_this.date}, value: ${_this.value}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $OverviewDayCopyWith<$Res>  {
  factory $OverviewDayCopyWith(OverviewDay value, $Res Function(OverviewDay) _then) = _$OverviewDayCopyWithImpl;
@useResult
$Res call({
 String date, double value, HabitLogStatus status
});




}
/// @nodoc
class _$OverviewDayCopyWithImpl<$Res>
    implements $OverviewDayCopyWith<$Res> {
  _$OverviewDayCopyWithImpl(this._self, this._then);

  final OverviewDay _self;
  final $Res Function(OverviewDay) _then;

/// Create a copy of OverviewDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? value = null,Object? status = null,}) {
  return _then(OverviewDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewDay].
extension OverviewDayPatterns on OverviewDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewDay value)  $default,){
final _that = this;
switch (_that) {
case _OverviewDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewDay value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  double value,  HabitLogStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewDay() when $default != null:
return $default(_that.date,_that.value,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  double value,  HabitLogStatus status)  $default,) {final _that = this;
switch (_that) {
case _OverviewDay():
return $default(_that.date,_that.value,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  double value,  HabitLogStatus status)?  $default,) {final _that = this;
switch (_that) {
case _OverviewDay() when $default != null:
return $default(_that.date,_that.value,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewDay implements OverviewDay {
  const _OverviewDay({required this.date, required this.value, required this.status});
  factory _OverviewDay.fromJson(Map<String, dynamic> json) => _$OverviewDayFromJson(json);

@override final  String date;
@override final  double value;
@override final  HabitLogStatus status;

/// Create a copy of OverviewDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewDayCopyWith<_OverviewDay> get copyWith => __$OverviewDayCopyWithImpl<_OverviewDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewDay&&(identical(other.date, date) || other.date == date)&&(identical(other.value, value) || other.value == value)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,value,status);
}

@override
String toString() {
    return 'OverviewDay(date: $date, value: $value, status: $status)';
}


}

/// @nodoc
abstract mixin class _$OverviewDayCopyWith<$Res> implements $OverviewDayCopyWith<$Res> {
  factory _$OverviewDayCopyWith(_OverviewDay value, $Res Function(_OverviewDay) _then) = __$OverviewDayCopyWithImpl;
@override @useResult
$Res call({
 String date, double value, HabitLogStatus status
});




}
/// @nodoc
class __$OverviewDayCopyWithImpl<$Res>
    implements _$OverviewDayCopyWith<$Res> {
  __$OverviewDayCopyWithImpl(this._self, this._then);

  final _OverviewDay _self;
  final $Res Function(_OverviewDay) _then;

/// Create a copy of OverviewDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? value = null,Object? status = null,}) {
  return _then(_OverviewDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitLogStatus,
  ));
}


}


/// @nodoc
mixin _$OverviewDailySummary {

 String get date;@JsonKey(name: 'completed_count') int get completedCount;@JsonKey(name: 'total_habits') int get totalHabits; int get percentage;
/// Create a copy of OverviewDailySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewDailySummaryCopyWith<OverviewDailySummary> get copyWith => _$OverviewDailySummaryCopyWithImpl<OverviewDailySummary>(this as OverviewDailySummary, _$identity);

  /// Serializes this OverviewDailySummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewDailySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewDailySummary&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.completedCount, _this.completedCount) || other.completedCount == _this.completedCount)&&(identical(other.totalHabits, _this.totalHabits) || other.totalHabits == _this.totalHabits)&&(identical(other.percentage, _this.percentage) || other.percentage == _this.percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewDailySummary;
  return Object.hash(runtimeType,_this.date,_this.completedCount,_this.totalHabits,_this.percentage);
}

@override
String toString() {
  final _this = this as OverviewDailySummary;
  return 'OverviewDailySummary(date: ${_this.date}, completedCount: ${_this.completedCount}, totalHabits: ${_this.totalHabits}, percentage: ${_this.percentage})';
}


}

/// @nodoc
abstract mixin class $OverviewDailySummaryCopyWith<$Res>  {
  factory $OverviewDailySummaryCopyWith(OverviewDailySummary value, $Res Function(OverviewDailySummary) _then) = _$OverviewDailySummaryCopyWithImpl;
@useResult
$Res call({
 String date,@JsonKey(name: 'completed_count') int completedCount,@JsonKey(name: 'total_habits') int totalHabits, int percentage
});




}
/// @nodoc
class _$OverviewDailySummaryCopyWithImpl<$Res>
    implements $OverviewDailySummaryCopyWith<$Res> {
  _$OverviewDailySummaryCopyWithImpl(this._self, this._then);

  final OverviewDailySummary _self;
  final $Res Function(OverviewDailySummary) _then;

/// Create a copy of OverviewDailySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? completedCount = null,Object? totalHabits = null,Object? percentage = null,}) {
  return _then(OverviewDailySummary(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,totalHabits: null == totalHabits ? _self.totalHabits : totalHabits // ignore: cast_nullable_to_non_nullable
as int,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewDailySummary].
extension OverviewDailySummaryPatterns on OverviewDailySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewDailySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewDailySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewDailySummary value)  $default,){
final _that = this;
switch (_that) {
case _OverviewDailySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewDailySummary value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewDailySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'completed_count')  int completedCount, @JsonKey(name: 'total_habits')  int totalHabits,  int percentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewDailySummary() when $default != null:
return $default(_that.date,_that.completedCount,_that.totalHabits,_that.percentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'completed_count')  int completedCount, @JsonKey(name: 'total_habits')  int totalHabits,  int percentage)  $default,) {final _that = this;
switch (_that) {
case _OverviewDailySummary():
return $default(_that.date,_that.completedCount,_that.totalHabits,_that.percentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @JsonKey(name: 'completed_count')  int completedCount, @JsonKey(name: 'total_habits')  int totalHabits,  int percentage)?  $default,) {final _that = this;
switch (_that) {
case _OverviewDailySummary() when $default != null:
return $default(_that.date,_that.completedCount,_that.totalHabits,_that.percentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewDailySummary implements OverviewDailySummary {
  const _OverviewDailySummary({required this.date, @JsonKey(name: 'completed_count') required this.completedCount, @JsonKey(name: 'total_habits') required this.totalHabits, required this.percentage});
  factory _OverviewDailySummary.fromJson(Map<String, dynamic> json) => _$OverviewDailySummaryFromJson(json);

@override final  String date;
@override@JsonKey(name: 'completed_count') final  int completedCount;
@override@JsonKey(name: 'total_habits') final  int totalHabits;
@override final  int percentage;

/// Create a copy of OverviewDailySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewDailySummaryCopyWith<_OverviewDailySummary> get copyWith => __$OverviewDailySummaryCopyWithImpl<_OverviewDailySummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewDailySummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewDailySummary&&(identical(other.date, date) || other.date == date)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount)&&(identical(other.totalHabits, totalHabits) || other.totalHabits == totalHabits)&&(identical(other.percentage, percentage) || other.percentage == percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,completedCount,totalHabits,percentage);
}

@override
String toString() {
    return 'OverviewDailySummary(date: $date, completedCount: $completedCount, totalHabits: $totalHabits, percentage: $percentage)';
}


}

/// @nodoc
abstract mixin class _$OverviewDailySummaryCopyWith<$Res> implements $OverviewDailySummaryCopyWith<$Res> {
  factory _$OverviewDailySummaryCopyWith(_OverviewDailySummary value, $Res Function(_OverviewDailySummary) _then) = __$OverviewDailySummaryCopyWithImpl;
@override @useResult
$Res call({
 String date,@JsonKey(name: 'completed_count') int completedCount,@JsonKey(name: 'total_habits') int totalHabits, int percentage
});




}
/// @nodoc
class __$OverviewDailySummaryCopyWithImpl<$Res>
    implements _$OverviewDailySummaryCopyWith<$Res> {
  __$OverviewDailySummaryCopyWithImpl(this._self, this._then);

  final _OverviewDailySummary _self;
  final $Res Function(_OverviewDailySummary) _then;

/// Create a copy of OverviewDailySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? completedCount = null,Object? totalHabits = null,Object? percentage = null,}) {
  return _then(_OverviewDailySummary(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,totalHabits: null == totalHabits ? _self.totalHabits : totalHabits // ignore: cast_nullable_to_non_nullable
as int,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OverviewToday {

 int get completed; int get total; double get rate;
/// Create a copy of OverviewToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewTodayCopyWith<OverviewToday> get copyWith => _$OverviewTodayCopyWithImpl<OverviewToday>(this as OverviewToday, _$identity);

  /// Serializes this OverviewToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverviewToday;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewToday&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.rate, _this.rate) || other.rate == _this.rate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverviewToday;
  return Object.hash(runtimeType,_this.completed,_this.total,_this.rate);
}

@override
String toString() {
  final _this = this as OverviewToday;
  return 'OverviewToday(completed: ${_this.completed}, total: ${_this.total}, rate: ${_this.rate})';
}


}

/// @nodoc
abstract mixin class $OverviewTodayCopyWith<$Res>  {
  factory $OverviewTodayCopyWith(OverviewToday value, $Res Function(OverviewToday) _then) = _$OverviewTodayCopyWithImpl;
@useResult
$Res call({
 int completed, int total, double rate
});




}
/// @nodoc
class _$OverviewTodayCopyWithImpl<$Res>
    implements $OverviewTodayCopyWith<$Res> {
  _$OverviewTodayCopyWithImpl(this._self, this._then);

  final OverviewToday _self;
  final $Res Function(OverviewToday) _then;

/// Create a copy of OverviewToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completed = null,Object? total = null,Object? rate = null,}) {
  return _then(OverviewToday(
completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewToday].
extension OverviewTodayPatterns on OverviewToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewToday value)  $default,){
final _that = this;
switch (_that) {
case _OverviewToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewToday value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completed,  int total,  double rate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewToday() when $default != null:
return $default(_that.completed,_that.total,_that.rate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completed,  int total,  double rate)  $default,) {final _that = this;
switch (_that) {
case _OverviewToday():
return $default(_that.completed,_that.total,_that.rate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completed,  int total,  double rate)?  $default,) {final _that = this;
switch (_that) {
case _OverviewToday() when $default != null:
return $default(_that.completed,_that.total,_that.rate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewToday implements OverviewToday {
  const _OverviewToday({required this.completed, required this.total, required this.rate});
  factory _OverviewToday.fromJson(Map<String, dynamic> json) => _$OverviewTodayFromJson(json);

@override final  int completed;
@override final  int total;
@override final  double rate;

/// Create a copy of OverviewToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewTodayCopyWith<_OverviewToday> get copyWith => __$OverviewTodayCopyWithImpl<_OverviewToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewTodayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewToday&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.total, total) || other.total == total)&&(identical(other.rate, rate) || other.rate == rate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,completed,total,rate);
}

@override
String toString() {
    return 'OverviewToday(completed: $completed, total: $total, rate: $rate)';
}


}

/// @nodoc
abstract mixin class _$OverviewTodayCopyWith<$Res> implements $OverviewTodayCopyWith<$Res> {
  factory _$OverviewTodayCopyWith(_OverviewToday value, $Res Function(_OverviewToday) _then) = __$OverviewTodayCopyWithImpl;
@override @useResult
$Res call({
 int completed, int total, double rate
});




}
/// @nodoc
class __$OverviewTodayCopyWithImpl<$Res>
    implements _$OverviewTodayCopyWith<$Res> {
  __$OverviewTodayCopyWithImpl(this._self, this._then);

  final _OverviewToday _self;
  final $Res Function(_OverviewToday) _then;

/// Create a copy of OverviewToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completed = null,Object? total = null,Object? rate = null,}) {
  return _then(_OverviewToday(
completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
