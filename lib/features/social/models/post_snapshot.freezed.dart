// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostSnapshot {

@JsonKey(name: 'habit_id') String? get habitId;@JsonKey(name: 'template_id') String? get templateId;@JsonKey(name: 'habit_name') String? get habitName; String? get category;@JsonKey(name: 'logged_value') double? get loggedValue; double? get value;@JsonKey(name: 'target_value') double? get targetValue; String? get unit;@JsonKey(name: 'streak_days') int? get streakDays; String? get date; String? get title; String? get takeaway;@JsonKey(name: 'goal_id') String? get goalId;@JsonKey(name: 'task_id') String? get taskId; bool? get completed;
/// Create a copy of PostSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostSnapshotCopyWith<PostSnapshot> get copyWith => _$PostSnapshotCopyWithImpl<PostSnapshot>(this as PostSnapshot, _$identity);

  /// Serializes this PostSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PostSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostSnapshot&&(identical(other.habitId, _this.habitId) || other.habitId == _this.habitId)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.habitName, _this.habitName) || other.habitName == _this.habitName)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.loggedValue, _this.loggedValue) || other.loggedValue == _this.loggedValue)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takeaway, _this.takeaway) || other.takeaway == _this.takeaway)&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.completed, _this.completed) || other.completed == _this.completed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PostSnapshot;
  return Object.hash(runtimeType,_this.habitId,_this.templateId,_this.habitName,_this.category,_this.loggedValue,_this.value,_this.targetValue,_this.unit,_this.streakDays,_this.date,_this.title,_this.takeaway,_this.goalId,_this.taskId,_this.completed);
}

@override
String toString() {
  final _this = this as PostSnapshot;
  return 'PostSnapshot(habitId: ${_this.habitId}, templateId: ${_this.templateId}, habitName: ${_this.habitName}, category: ${_this.category}, loggedValue: ${_this.loggedValue}, value: ${_this.value}, targetValue: ${_this.targetValue}, unit: ${_this.unit}, streakDays: ${_this.streakDays}, date: ${_this.date}, title: ${_this.title}, takeaway: ${_this.takeaway}, goalId: ${_this.goalId}, taskId: ${_this.taskId}, completed: ${_this.completed})';
}


}

/// @nodoc
abstract mixin class $PostSnapshotCopyWith<$Res>  {
  factory $PostSnapshotCopyWith(PostSnapshot value, $Res Function(PostSnapshot) _then) = _$PostSnapshotCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'habit_id') String? habitId,@JsonKey(name: 'template_id') String? templateId,@JsonKey(name: 'habit_name') String? habitName, String? category,@JsonKey(name: 'logged_value') double? loggedValue, double? value,@JsonKey(name: 'target_value') double? targetValue, String? unit,@JsonKey(name: 'streak_days') int? streakDays, String? date, String? title, String? takeaway,@JsonKey(name: 'goal_id') String? goalId,@JsonKey(name: 'task_id') String? taskId, bool? completed
});




}
/// @nodoc
class _$PostSnapshotCopyWithImpl<$Res>
    implements $PostSnapshotCopyWith<$Res> {
  _$PostSnapshotCopyWithImpl(this._self, this._then);

  final PostSnapshot _self;
  final $Res Function(PostSnapshot) _then;

/// Create a copy of PostSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = freezed,Object? templateId = freezed,Object? habitName = freezed,Object? category = freezed,Object? loggedValue = freezed,Object? value = freezed,Object? targetValue = freezed,Object? unit = freezed,Object? streakDays = freezed,Object? date = freezed,Object? title = freezed,Object? takeaway = freezed,Object? goalId = freezed,Object? taskId = freezed,Object? completed = freezed,}) {
  return _then(PostSnapshot(
habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,habitName: freezed == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,loggedValue: freezed == loggedValue ? _self.loggedValue : loggedValue // ignore: cast_nullable_to_non_nullable
as double?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,targetValue: freezed == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,streakDays: freezed == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,completed: freezed == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [PostSnapshot].
extension PostSnapshotPatterns on PostSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _PostSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _PostSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'habit_id')  String? habitId, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'habit_name')  String? habitName,  String? category, @JsonKey(name: 'logged_value')  double? loggedValue,  double? value, @JsonKey(name: 'target_value')  double? targetValue,  String? unit, @JsonKey(name: 'streak_days')  int? streakDays,  String? date,  String? title,  String? takeaway, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId,  bool? completed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostSnapshot() when $default != null:
return $default(_that.habitId,_that.templateId,_that.habitName,_that.category,_that.loggedValue,_that.value,_that.targetValue,_that.unit,_that.streakDays,_that.date,_that.title,_that.takeaway,_that.goalId,_that.taskId,_that.completed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'habit_id')  String? habitId, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'habit_name')  String? habitName,  String? category, @JsonKey(name: 'logged_value')  double? loggedValue,  double? value, @JsonKey(name: 'target_value')  double? targetValue,  String? unit, @JsonKey(name: 'streak_days')  int? streakDays,  String? date,  String? title,  String? takeaway, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId,  bool? completed)  $default,) {final _that = this;
switch (_that) {
case _PostSnapshot():
return $default(_that.habitId,_that.templateId,_that.habitName,_that.category,_that.loggedValue,_that.value,_that.targetValue,_that.unit,_that.streakDays,_that.date,_that.title,_that.takeaway,_that.goalId,_that.taskId,_that.completed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'habit_id')  String? habitId, @JsonKey(name: 'template_id')  String? templateId, @JsonKey(name: 'habit_name')  String? habitName,  String? category, @JsonKey(name: 'logged_value')  double? loggedValue,  double? value, @JsonKey(name: 'target_value')  double? targetValue,  String? unit, @JsonKey(name: 'streak_days')  int? streakDays,  String? date,  String? title,  String? takeaway, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId,  bool? completed)?  $default,) {final _that = this;
switch (_that) {
case _PostSnapshot() when $default != null:
return $default(_that.habitId,_that.templateId,_that.habitName,_that.category,_that.loggedValue,_that.value,_that.targetValue,_that.unit,_that.streakDays,_that.date,_that.title,_that.takeaway,_that.goalId,_that.taskId,_that.completed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostSnapshot implements PostSnapshot {
  const _PostSnapshot({@JsonKey(name: 'habit_id') this.habitId, @JsonKey(name: 'template_id') this.templateId, @JsonKey(name: 'habit_name') this.habitName, this.category, @JsonKey(name: 'logged_value') this.loggedValue, this.value, @JsonKey(name: 'target_value') this.targetValue, this.unit, @JsonKey(name: 'streak_days') this.streakDays, this.date, this.title, this.takeaway, @JsonKey(name: 'goal_id') this.goalId, @JsonKey(name: 'task_id') this.taskId, this.completed});
  factory _PostSnapshot.fromJson(Map<String, dynamic> json) => _$PostSnapshotFromJson(json);

@override@JsonKey(name: 'habit_id') final  String? habitId;
@override@JsonKey(name: 'template_id') final  String? templateId;
@override@JsonKey(name: 'habit_name') final  String? habitName;
@override final  String? category;
@override@JsonKey(name: 'logged_value') final  double? loggedValue;
@override final  double? value;
@override@JsonKey(name: 'target_value') final  double? targetValue;
@override final  String? unit;
@override@JsonKey(name: 'streak_days') final  int? streakDays;
@override final  String? date;
@override final  String? title;
@override final  String? takeaway;
@override@JsonKey(name: 'goal_id') final  String? goalId;
@override@JsonKey(name: 'task_id') final  String? taskId;
@override final  bool? completed;

/// Create a copy of PostSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostSnapshotCopyWith<_PostSnapshot> get copyWith => __$PostSnapshotCopyWithImpl<_PostSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostSnapshot&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.habitName, habitName) || other.habitName == habitName)&&(identical(other.category, category) || other.category == category)&&(identical(other.loggedValue, loggedValue) || other.loggedValue == loggedValue)&&(identical(other.value, value) || other.value == value)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.takeaway, takeaway) || other.takeaway == takeaway)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.completed, completed) || other.completed == completed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,habitId,templateId,habitName,category,loggedValue,value,targetValue,unit,streakDays,date,title,takeaway,goalId,taskId,completed);
}

@override
String toString() {
    return 'PostSnapshot(habitId: $habitId, templateId: $templateId, habitName: $habitName, category: $category, loggedValue: $loggedValue, value: $value, targetValue: $targetValue, unit: $unit, streakDays: $streakDays, date: $date, title: $title, takeaway: $takeaway, goalId: $goalId, taskId: $taskId, completed: $completed)';
}


}

/// @nodoc
abstract mixin class _$PostSnapshotCopyWith<$Res> implements $PostSnapshotCopyWith<$Res> {
  factory _$PostSnapshotCopyWith(_PostSnapshot value, $Res Function(_PostSnapshot) _then) = __$PostSnapshotCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'habit_id') String? habitId,@JsonKey(name: 'template_id') String? templateId,@JsonKey(name: 'habit_name') String? habitName, String? category,@JsonKey(name: 'logged_value') double? loggedValue, double? value,@JsonKey(name: 'target_value') double? targetValue, String? unit,@JsonKey(name: 'streak_days') int? streakDays, String? date, String? title, String? takeaway,@JsonKey(name: 'goal_id') String? goalId,@JsonKey(name: 'task_id') String? taskId, bool? completed
});




}
/// @nodoc
class __$PostSnapshotCopyWithImpl<$Res>
    implements _$PostSnapshotCopyWith<$Res> {
  __$PostSnapshotCopyWithImpl(this._self, this._then);

  final _PostSnapshot _self;
  final $Res Function(_PostSnapshot) _then;

/// Create a copy of PostSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = freezed,Object? templateId = freezed,Object? habitName = freezed,Object? category = freezed,Object? loggedValue = freezed,Object? value = freezed,Object? targetValue = freezed,Object? unit = freezed,Object? streakDays = freezed,Object? date = freezed,Object? title = freezed,Object? takeaway = freezed,Object? goalId = freezed,Object? taskId = freezed,Object? completed = freezed,}) {
  return _then(_PostSnapshot(
habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,habitName: freezed == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,loggedValue: freezed == loggedValue ? _self.loggedValue : loggedValue // ignore: cast_nullable_to_non_nullable
as double?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,targetValue: freezed == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,streakDays: freezed == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,completed: freezed == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
