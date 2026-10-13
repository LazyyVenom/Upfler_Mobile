// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_attachment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostAttachment {

 String get id;@JsonKey(name: 'attachment_type') AttachmentType get attachmentType;@JsonKey(name: 'habit_log_id') String? get habitLogId;@JsonKey(name: 'learning_id') String? get learningId;@JsonKey(name: 'goal_id') String? get goalId;@JsonKey(name: 'task_id') String? get taskId;@JsonKey(name: 'snapshot_data') PostSnapshot? get snapshotData;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PostAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostAttachmentCopyWith<PostAttachment> get copyWith => _$PostAttachmentCopyWithImpl<PostAttachment>(this as PostAttachment, _$identity);

  /// Serializes this PostAttachment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PostAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostAttachment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.attachmentType, _this.attachmentType) || other.attachmentType == _this.attachmentType)&&(identical(other.habitLogId, _this.habitLogId) || other.habitLogId == _this.habitLogId)&&(identical(other.learningId, _this.learningId) || other.learningId == _this.learningId)&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.snapshotData, _this.snapshotData) || other.snapshotData == _this.snapshotData)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PostAttachment;
  return Object.hash(runtimeType,_this.id,_this.attachmentType,_this.habitLogId,_this.learningId,_this.goalId,_this.taskId,_this.snapshotData,_this.createdAt);
}

@override
String toString() {
  final _this = this as PostAttachment;
  return 'PostAttachment(id: ${_this.id}, attachmentType: ${_this.attachmentType}, habitLogId: ${_this.habitLogId}, learningId: ${_this.learningId}, goalId: ${_this.goalId}, taskId: ${_this.taskId}, snapshotData: ${_this.snapshotData}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PostAttachmentCopyWith<$Res>  {
  factory $PostAttachmentCopyWith(PostAttachment value, $Res Function(PostAttachment) _then) = _$PostAttachmentCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'attachment_type') AttachmentType attachmentType,@JsonKey(name: 'habit_log_id') String? habitLogId,@JsonKey(name: 'learning_id') String? learningId,@JsonKey(name: 'goal_id') String? goalId,@JsonKey(name: 'task_id') String? taskId,@JsonKey(name: 'snapshot_data') PostSnapshot? snapshotData,@JsonKey(name: 'created_at') DateTime createdAt
});


$PostSnapshotCopyWith<$Res>? get snapshotData;

}
/// @nodoc
class _$PostAttachmentCopyWithImpl<$Res>
    implements $PostAttachmentCopyWith<$Res> {
  _$PostAttachmentCopyWithImpl(this._self, this._then);

  final PostAttachment _self;
  final $Res Function(PostAttachment) _then;

/// Create a copy of PostAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? attachmentType = null,Object? habitLogId = freezed,Object? learningId = freezed,Object? goalId = freezed,Object? taskId = freezed,Object? snapshotData = freezed,Object? createdAt = null,}) {
  return _then(PostAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,attachmentType: null == attachmentType ? _self.attachmentType : attachmentType // ignore: cast_nullable_to_non_nullable
as AttachmentType,habitLogId: freezed == habitLogId ? _self.habitLogId : habitLogId // ignore: cast_nullable_to_non_nullable
as String?,learningId: freezed == learningId ? _self.learningId : learningId // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,snapshotData: freezed == snapshotData ? _self.snapshotData : snapshotData // ignore: cast_nullable_to_non_nullable
as PostSnapshot?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of PostAttachment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostSnapshotCopyWith<$Res>? get snapshotData {
    if (_self.snapshotData == null) {
    return null;
  }

  return $PostSnapshotCopyWith<$Res>(_self.snapshotData!, (value) {
    return _then(_self.copyWith(snapshotData: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostAttachment].
extension PostAttachmentPatterns on PostAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostAttachment value)  $default,){
final _that = this;
switch (_that) {
case _PostAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _PostAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'attachment_type')  AttachmentType attachmentType, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'learning_id')  String? learningId, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'snapshot_data')  PostSnapshot? snapshotData, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostAttachment() when $default != null:
return $default(_that.id,_that.attachmentType,_that.habitLogId,_that.learningId,_that.goalId,_that.taskId,_that.snapshotData,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'attachment_type')  AttachmentType attachmentType, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'learning_id')  String? learningId, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'snapshot_data')  PostSnapshot? snapshotData, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PostAttachment():
return $default(_that.id,_that.attachmentType,_that.habitLogId,_that.learningId,_that.goalId,_that.taskId,_that.snapshotData,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'attachment_type')  AttachmentType attachmentType, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'learning_id')  String? learningId, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'snapshot_data')  PostSnapshot? snapshotData, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PostAttachment() when $default != null:
return $default(_that.id,_that.attachmentType,_that.habitLogId,_that.learningId,_that.goalId,_that.taskId,_that.snapshotData,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostAttachment implements PostAttachment {
  const _PostAttachment({required this.id, @JsonKey(name: 'attachment_type') required this.attachmentType, @JsonKey(name: 'habit_log_id') this.habitLogId, @JsonKey(name: 'learning_id') this.learningId, @JsonKey(name: 'goal_id') this.goalId, @JsonKey(name: 'task_id') this.taskId, @JsonKey(name: 'snapshot_data') this.snapshotData, @JsonKey(name: 'created_at') required this.createdAt});
  factory _PostAttachment.fromJson(Map<String, dynamic> json) => _$PostAttachmentFromJson(json);

@override final  String id;
@override@JsonKey(name: 'attachment_type') final  AttachmentType attachmentType;
@override@JsonKey(name: 'habit_log_id') final  String? habitLogId;
@override@JsonKey(name: 'learning_id') final  String? learningId;
@override@JsonKey(name: 'goal_id') final  String? goalId;
@override@JsonKey(name: 'task_id') final  String? taskId;
@override@JsonKey(name: 'snapshot_data') final  PostSnapshot? snapshotData;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PostAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostAttachmentCopyWith<_PostAttachment> get copyWith => __$PostAttachmentCopyWithImpl<_PostAttachment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostAttachmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.attachmentType, attachmentType) || other.attachmentType == attachmentType)&&(identical(other.habitLogId, habitLogId) || other.habitLogId == habitLogId)&&(identical(other.learningId, learningId) || other.learningId == learningId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.snapshotData, snapshotData) || other.snapshotData == snapshotData)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,attachmentType,habitLogId,learningId,goalId,taskId,snapshotData,createdAt);
}

@override
String toString() {
    return 'PostAttachment(id: $id, attachmentType: $attachmentType, habitLogId: $habitLogId, learningId: $learningId, goalId: $goalId, taskId: $taskId, snapshotData: $snapshotData, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PostAttachmentCopyWith<$Res> implements $PostAttachmentCopyWith<$Res> {
  factory _$PostAttachmentCopyWith(_PostAttachment value, $Res Function(_PostAttachment) _then) = __$PostAttachmentCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'attachment_type') AttachmentType attachmentType,@JsonKey(name: 'habit_log_id') String? habitLogId,@JsonKey(name: 'learning_id') String? learningId,@JsonKey(name: 'goal_id') String? goalId,@JsonKey(name: 'task_id') String? taskId,@JsonKey(name: 'snapshot_data') PostSnapshot? snapshotData,@JsonKey(name: 'created_at') DateTime createdAt
});


@override $PostSnapshotCopyWith<$Res>? get snapshotData;

}
/// @nodoc
class __$PostAttachmentCopyWithImpl<$Res>
    implements _$PostAttachmentCopyWith<$Res> {
  __$PostAttachmentCopyWithImpl(this._self, this._then);

  final _PostAttachment _self;
  final $Res Function(_PostAttachment) _then;

/// Create a copy of PostAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? attachmentType = null,Object? habitLogId = freezed,Object? learningId = freezed,Object? goalId = freezed,Object? taskId = freezed,Object? snapshotData = freezed,Object? createdAt = null,}) {
  return _then(_PostAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,attachmentType: null == attachmentType ? _self.attachmentType : attachmentType // ignore: cast_nullable_to_non_nullable
as AttachmentType,habitLogId: freezed == habitLogId ? _self.habitLogId : habitLogId // ignore: cast_nullable_to_non_nullable
as String?,learningId: freezed == learningId ? _self.learningId : learningId // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,snapshotData: freezed == snapshotData ? _self.snapshotData : snapshotData // ignore: cast_nullable_to_non_nullable
as PostSnapshot?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of PostAttachment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostSnapshotCopyWith<$Res>? get snapshotData {
    if (_self.snapshotData == null) {
    return null;
  }

  return $PostSnapshotCopyWith<$Res>(_self.snapshotData!, (value) {
    return _then(_self.copyWith(snapshotData: value));
  });
}
}

// dart format on
