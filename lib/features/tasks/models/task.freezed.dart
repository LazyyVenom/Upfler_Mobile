// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Task {

 String get id; String get title; bool get completed;@JsonKey(name: 'publishing_type') PublishingType get publishingType;@JsonKey(name: 'end_time') DateTime? get endTime;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'completed_at') DateTime? get completedAt; RewardSummary? get rewards;
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCopyWith<Task> get copyWith => _$TaskCopyWithImpl<Task>(this as Task, _$identity);

  /// Serializes this Task to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Task;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Task&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.rewards, _this.rewards) || other.rewards == _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Task;
  return Object.hash(runtimeType,_this.id,_this.title,_this.completed,_this.publishingType,_this.endTime,_this.createdAt,_this.completedAt,_this.rewards);
}

@override
String toString() {
  final _this = this as Task;
  return 'Task(id: ${_this.id}, title: ${_this.title}, completed: ${_this.completed}, publishingType: ${_this.publishingType}, endTime: ${_this.endTime}, createdAt: ${_this.createdAt}, completedAt: ${_this.completedAt}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $TaskCopyWith<$Res>  {
  factory $TaskCopyWith(Task value, $Res Function(Task) _then) = _$TaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, bool completed,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'end_time') DateTime? endTime,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'completed_at') DateTime? completedAt, RewardSummary? rewards
});


$RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class _$TaskCopyWithImpl<$Res>
    implements $TaskCopyWith<$Res> {
  _$TaskCopyWithImpl(this._self, this._then);

  final Task _self;
  final $Res Function(Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? completed = null,Object? publishingType = null,Object? endTime = freezed,Object? createdAt = null,Object? completedAt = freezed,Object? rewards = freezed,}) {
  return _then(Task(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}
/// Create a copy of Task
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


/// Adds pattern-matching-related methods to [Task].
extension TaskPatterns on Task {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Task value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Task value)  $default,){
final _that = this;
switch (_that) {
case _Task():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Task value)?  $default,){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  bool completed, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'end_time')  DateTime? endTime, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt,  RewardSummary? rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.title,_that.completed,_that.publishingType,_that.endTime,_that.createdAt,_that.completedAt,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  bool completed, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'end_time')  DateTime? endTime, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt,  RewardSummary? rewards)  $default,) {final _that = this;
switch (_that) {
case _Task():
return $default(_that.id,_that.title,_that.completed,_that.publishingType,_that.endTime,_that.createdAt,_that.completedAt,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  bool completed, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'end_time')  DateTime? endTime, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt,  RewardSummary? rewards)?  $default,) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.title,_that.completed,_that.publishingType,_that.endTime,_that.createdAt,_that.completedAt,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Task implements Task {
  const _Task({required this.id, required this.title, this.completed = false, @JsonKey(name: 'publishing_type') this.publishingType = PublishingType.private, @JsonKey(name: 'end_time') this.endTime, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'completed_at') this.completedAt, this.rewards});
  factory _Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  bool completed;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;
@override@JsonKey(name: 'end_time') final  DateTime? endTime;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override final  RewardSummary? rewards;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskCopyWith<_Task> get copyWith => __$TaskCopyWithImpl<_Task>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Task&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.rewards, rewards) || other.rewards == rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,completed,publishingType,endTime,createdAt,completedAt,rewards);
}

@override
String toString() {
    return 'Task(id: $id, title: $title, completed: $completed, publishingType: $publishingType, endTime: $endTime, createdAt: $createdAt, completedAt: $completedAt, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$TaskCopyWith<$Res> implements $TaskCopyWith<$Res> {
  factory _$TaskCopyWith(_Task value, $Res Function(_Task) _then) = __$TaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, bool completed,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'end_time') DateTime? endTime,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'completed_at') DateTime? completedAt, RewardSummary? rewards
});


@override $RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class __$TaskCopyWithImpl<$Res>
    implements _$TaskCopyWith<$Res> {
  __$TaskCopyWithImpl(this._self, this._then);

  final _Task _self;
  final $Res Function(_Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? completed = null,Object? publishingType = null,Object? endTime = freezed,Object? createdAt = null,Object? completedAt = freezed,Object? rewards = freezed,}) {
  return _then(_Task(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}

/// Create a copy of Task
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
mixin _$TaskCreate {

 String get title; bool get completed;@JsonKey(name: 'publishing_type') PublishingType get publishingType;@JsonKey(name: 'end_time') DateTime? get endTime;
/// Create a copy of TaskCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCreateCopyWith<TaskCreate> get copyWith => _$TaskCreateCopyWithImpl<TaskCreate>(this as TaskCreate, _$identity);

  /// Serializes this TaskCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaskCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskCreate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskCreate;
  return Object.hash(runtimeType,_this.title,_this.completed,_this.publishingType,_this.endTime);
}

@override
String toString() {
  final _this = this as TaskCreate;
  return 'TaskCreate(title: ${_this.title}, completed: ${_this.completed}, publishingType: ${_this.publishingType}, endTime: ${_this.endTime})';
}


}

/// @nodoc
abstract mixin class $TaskCreateCopyWith<$Res>  {
  factory $TaskCreateCopyWith(TaskCreate value, $Res Function(TaskCreate) _then) = _$TaskCreateCopyWithImpl;
@useResult
$Res call({
 String title, bool completed,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'end_time') DateTime? endTime
});




}
/// @nodoc
class _$TaskCreateCopyWithImpl<$Res>
    implements $TaskCreateCopyWith<$Res> {
  _$TaskCreateCopyWithImpl(this._self, this._then);

  final TaskCreate _self;
  final $Res Function(TaskCreate) _then;

/// Create a copy of TaskCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? completed = null,Object? publishingType = null,Object? endTime = freezed,}) {
  return _then(TaskCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskCreate].
extension TaskCreatePatterns on TaskCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskCreate value)  $default,){
final _that = this;
switch (_that) {
case _TaskCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TaskCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  bool completed, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'end_time')  DateTime? endTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskCreate() when $default != null:
return $default(_that.title,_that.completed,_that.publishingType,_that.endTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  bool completed, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'end_time')  DateTime? endTime)  $default,) {final _that = this;
switch (_that) {
case _TaskCreate():
return $default(_that.title,_that.completed,_that.publishingType,_that.endTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  bool completed, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'end_time')  DateTime? endTime)?  $default,) {final _that = this;
switch (_that) {
case _TaskCreate() when $default != null:
return $default(_that.title,_that.completed,_that.publishingType,_that.endTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskCreate implements TaskCreate {
  const _TaskCreate({required this.title, this.completed = false, @JsonKey(name: 'publishing_type') this.publishingType = PublishingType.private, @JsonKey(name: 'end_time') this.endTime});
  factory _TaskCreate.fromJson(Map<String, dynamic> json) => _$TaskCreateFromJson(json);

@override final  String title;
@override@JsonKey() final  bool completed;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;
@override@JsonKey(name: 'end_time') final  DateTime? endTime;

/// Create a copy of TaskCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskCreateCopyWith<_TaskCreate> get copyWith => __$TaskCreateCopyWithImpl<_TaskCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.endTime, endTime) || other.endTime == endTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,completed,publishingType,endTime);
}

@override
String toString() {
    return 'TaskCreate(title: $title, completed: $completed, publishingType: $publishingType, endTime: $endTime)';
}


}

/// @nodoc
abstract mixin class _$TaskCreateCopyWith<$Res> implements $TaskCreateCopyWith<$Res> {
  factory _$TaskCreateCopyWith(_TaskCreate value, $Res Function(_TaskCreate) _then) = __$TaskCreateCopyWithImpl;
@override @useResult
$Res call({
 String title, bool completed,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'end_time') DateTime? endTime
});




}
/// @nodoc
class __$TaskCreateCopyWithImpl<$Res>
    implements _$TaskCreateCopyWith<$Res> {
  __$TaskCreateCopyWithImpl(this._self, this._then);

  final _TaskCreate _self;
  final $Res Function(_TaskCreate) _then;

/// Create a copy of TaskCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? completed = null,Object? publishingType = null,Object? endTime = freezed,}) {
  return _then(_TaskCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TaskUpdate {

 String? get title; bool? get completed;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(name: 'end_time') DateTime? get endTime;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearEndTime;
/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskUpdateCopyWith<TaskUpdate> get copyWith => _$TaskUpdateCopyWithImpl<TaskUpdate>(this as TaskUpdate, _$identity);

  /// Serializes this TaskUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaskUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskUpdate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.clearEndTime, _this.clearEndTime) || other.clearEndTime == _this.clearEndTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskUpdate;
  return Object.hash(runtimeType,_this.title,_this.completed,_this.publishingType,_this.endTime,_this.clearEndTime);
}

@override
String toString() {
  final _this = this as TaskUpdate;
  return 'TaskUpdate(title: ${_this.title}, completed: ${_this.completed}, publishingType: ${_this.publishingType}, endTime: ${_this.endTime}, clearEndTime: ${_this.clearEndTime})';
}


}

/// @nodoc
abstract mixin class $TaskUpdateCopyWith<$Res>  {
  factory $TaskUpdateCopyWith(TaskUpdate value, $Res Function(TaskUpdate) _then) = _$TaskUpdateCopyWithImpl;
@useResult
$Res call({
 String? title, bool? completed,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'end_time') DateTime? endTime,@JsonKey(includeToJson: false, includeFromJson: false) bool clearEndTime
});




}
/// @nodoc
class _$TaskUpdateCopyWithImpl<$Res>
    implements $TaskUpdateCopyWith<$Res> {
  _$TaskUpdateCopyWithImpl(this._self, this._then);

  final TaskUpdate _self;
  final $Res Function(TaskUpdate) _then;

/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? completed = freezed,Object? publishingType = freezed,Object? endTime = freezed,Object? clearEndTime = null,}) {
  return _then(TaskUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,completed: freezed == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,clearEndTime: null == clearEndTime ? _self.clearEndTime : clearEndTime // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskUpdate].
extension TaskUpdatePatterns on TaskUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TaskUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  bool? completed, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'end_time')  DateTime? endTime, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearEndTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
return $default(_that.title,_that.completed,_that.publishingType,_that.endTime,_that.clearEndTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  bool? completed, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'end_time')  DateTime? endTime, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearEndTime)  $default,) {final _that = this;
switch (_that) {
case _TaskUpdate():
return $default(_that.title,_that.completed,_that.publishingType,_that.endTime,_that.clearEndTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  bool? completed, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'end_time')  DateTime? endTime, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearEndTime)?  $default,) {final _that = this;
switch (_that) {
case _TaskUpdate() when $default != null:
return $default(_that.title,_that.completed,_that.publishingType,_that.endTime,_that.clearEndTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskUpdate extends TaskUpdate {
  const _TaskUpdate({this.title, this.completed, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(name: 'end_time') this.endTime, @JsonKey(includeToJson: false, includeFromJson: false) this.clearEndTime = false}): super._();
  factory _TaskUpdate.fromJson(Map<String, dynamic> json) => _$TaskUpdateFromJson(json);

@override final  String? title;
@override final  bool? completed;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(name: 'end_time') final  DateTime? endTime;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearEndTime;

/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskUpdateCopyWith<_TaskUpdate> get copyWith => __$TaskUpdateCopyWithImpl<_TaskUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskUpdate&&(identical(other.title, title) || other.title == title)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.clearEndTime, clearEndTime) || other.clearEndTime == clearEndTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,completed,publishingType,endTime,clearEndTime);
}

@override
String toString() {
    return 'TaskUpdate(title: $title, completed: $completed, publishingType: $publishingType, endTime: $endTime, clearEndTime: $clearEndTime)';
}


}

/// @nodoc
abstract mixin class _$TaskUpdateCopyWith<$Res> implements $TaskUpdateCopyWith<$Res> {
  factory _$TaskUpdateCopyWith(_TaskUpdate value, $Res Function(_TaskUpdate) _then) = __$TaskUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? title, bool? completed,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'end_time') DateTime? endTime,@JsonKey(includeToJson: false, includeFromJson: false) bool clearEndTime
});




}
/// @nodoc
class __$TaskUpdateCopyWithImpl<$Res>
    implements _$TaskUpdateCopyWith<$Res> {
  __$TaskUpdateCopyWithImpl(this._self, this._then);

  final _TaskUpdate _self;
  final $Res Function(_TaskUpdate) _then;

/// Create a copy of TaskUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? completed = freezed,Object? publishingType = freezed,Object? endTime = freezed,Object? clearEndTime = null,}) {
  return _then(_TaskUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,completed: freezed == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,clearEndTime: null == clearEndTime ? _self.clearEndTime : clearEndTime // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TaskStats {

@JsonKey(name: 'completed_total') int get completedTotal;@JsonKey(name: 'open_total') int get openTotal;
/// Create a copy of TaskStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskStatsCopyWith<TaskStats> get copyWith => _$TaskStatsCopyWithImpl<TaskStats>(this as TaskStats, _$identity);

  /// Serializes this TaskStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaskStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskStats&&(identical(other.completedTotal, _this.completedTotal) || other.completedTotal == _this.completedTotal)&&(identical(other.openTotal, _this.openTotal) || other.openTotal == _this.openTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskStats;
  return Object.hash(runtimeType,_this.completedTotal,_this.openTotal);
}

@override
String toString() {
  final _this = this as TaskStats;
  return 'TaskStats(completedTotal: ${_this.completedTotal}, openTotal: ${_this.openTotal})';
}


}

/// @nodoc
abstract mixin class $TaskStatsCopyWith<$Res>  {
  factory $TaskStatsCopyWith(TaskStats value, $Res Function(TaskStats) _then) = _$TaskStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'completed_total') int completedTotal,@JsonKey(name: 'open_total') int openTotal
});




}
/// @nodoc
class _$TaskStatsCopyWithImpl<$Res>
    implements $TaskStatsCopyWith<$Res> {
  _$TaskStatsCopyWithImpl(this._self, this._then);

  final TaskStats _self;
  final $Res Function(TaskStats) _then;

/// Create a copy of TaskStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completedTotal = null,Object? openTotal = null,}) {
  return _then(TaskStats(
completedTotal: null == completedTotal ? _self.completedTotal : completedTotal // ignore: cast_nullable_to_non_nullable
as int,openTotal: null == openTotal ? _self.openTotal : openTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskStats].
extension TaskStatsPatterns on TaskStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskStats value)  $default,){
final _that = this;
switch (_that) {
case _TaskStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskStats value)?  $default,){
final _that = this;
switch (_that) {
case _TaskStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'completed_total')  int completedTotal, @JsonKey(name: 'open_total')  int openTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskStats() when $default != null:
return $default(_that.completedTotal,_that.openTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'completed_total')  int completedTotal, @JsonKey(name: 'open_total')  int openTotal)  $default,) {final _that = this;
switch (_that) {
case _TaskStats():
return $default(_that.completedTotal,_that.openTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'completed_total')  int completedTotal, @JsonKey(name: 'open_total')  int openTotal)?  $default,) {final _that = this;
switch (_that) {
case _TaskStats() when $default != null:
return $default(_that.completedTotal,_that.openTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskStats implements TaskStats {
  const _TaskStats({@JsonKey(name: 'completed_total') required this.completedTotal, @JsonKey(name: 'open_total') required this.openTotal});
  factory _TaskStats.fromJson(Map<String, dynamic> json) => _$TaskStatsFromJson(json);

@override@JsonKey(name: 'completed_total') final  int completedTotal;
@override@JsonKey(name: 'open_total') final  int openTotal;

/// Create a copy of TaskStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskStatsCopyWith<_TaskStats> get copyWith => __$TaskStatsCopyWithImpl<_TaskStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskStats&&(identical(other.completedTotal, completedTotal) || other.completedTotal == completedTotal)&&(identical(other.openTotal, openTotal) || other.openTotal == openTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,completedTotal,openTotal);
}

@override
String toString() {
    return 'TaskStats(completedTotal: $completedTotal, openTotal: $openTotal)';
}


}

/// @nodoc
abstract mixin class _$TaskStatsCopyWith<$Res> implements $TaskStatsCopyWith<$Res> {
  factory _$TaskStatsCopyWith(_TaskStats value, $Res Function(_TaskStats) _then) = __$TaskStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'completed_total') int completedTotal,@JsonKey(name: 'open_total') int openTotal
});




}
/// @nodoc
class __$TaskStatsCopyWithImpl<$Res>
    implements _$TaskStatsCopyWith<$Res> {
  __$TaskStatsCopyWithImpl(this._self, this._then);

  final _TaskStats _self;
  final $Res Function(_TaskStats) _then;

/// Create a copy of TaskStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completedTotal = null,Object? openTotal = null,}) {
  return _then(_TaskStats(
completedTotal: null == completedTotal ? _self.completedTotal : completedTotal // ignore: cast_nullable_to_non_nullable
as int,openTotal: null == openTotal ? _self.openTotal : openTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
