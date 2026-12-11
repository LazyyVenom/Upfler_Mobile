// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_post_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatePostRequest {

 String? get title; String get content;@JsonKey(name: 'publishing_type') PublishingType get publishingType; List<CreateAttachmentRequest> get attachments;
/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePostRequestCopyWith<CreatePostRequest> get copyWith => _$CreatePostRequestCopyWithImpl<CreatePostRequest>(this as CreatePostRequest, _$identity);

  /// Serializes this CreatePostRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatePostRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePostRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatePostRequest;
  return Object.hash(runtimeType,_this.title,_this.content,_this.publishingType,const DeepCollectionEquality().hash(_this.attachments));
}

@override
String toString() {
  final _this = this as CreatePostRequest;
  return 'CreatePostRequest(title: ${_this.title}, content: ${_this.content}, publishingType: ${_this.publishingType}, attachments: ${_this.attachments})';
}


}

/// @nodoc
abstract mixin class $CreatePostRequestCopyWith<$Res>  {
  factory $CreatePostRequestCopyWith(CreatePostRequest value, $Res Function(CreatePostRequest) _then) = _$CreatePostRequestCopyWithImpl;
@useResult
$Res call({
 String? title, String content,@JsonKey(name: 'publishing_type') PublishingType publishingType, List<CreateAttachmentRequest> attachments
});




}
/// @nodoc
class _$CreatePostRequestCopyWithImpl<$Res>
    implements $CreatePostRequestCopyWith<$Res> {
  _$CreatePostRequestCopyWithImpl(this._self, this._then);

  final CreatePostRequest _self;
  final $Res Function(CreatePostRequest) _then;

/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? content = null,Object? publishingType = null,Object? attachments = null,}) {
  return _then(CreatePostRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<CreateAttachmentRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatePostRequest].
extension CreatePostRequestPatterns on CreatePostRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatePostRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatePostRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreatePostRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatePostRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String content, @JsonKey(name: 'publishing_type')  PublishingType publishingType,  List<CreateAttachmentRequest> attachments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
return $default(_that.title,_that.content,_that.publishingType,_that.attachments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String content, @JsonKey(name: 'publishing_type')  PublishingType publishingType,  List<CreateAttachmentRequest> attachments)  $default,) {final _that = this;
switch (_that) {
case _CreatePostRequest():
return $default(_that.title,_that.content,_that.publishingType,_that.attachments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String content, @JsonKey(name: 'publishing_type')  PublishingType publishingType,  List<CreateAttachmentRequest> attachments)?  $default,) {final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
return $default(_that.title,_that.content,_that.publishingType,_that.attachments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatePostRequest implements CreatePostRequest {
  const _CreatePostRequest({this.title, required this.content, @JsonKey(name: 'publishing_type') this.publishingType = PublishingType.public,  List<CreateAttachmentRequest> attachments = const []}): _attachments = attachments;
  factory _CreatePostRequest.fromJson(Map<String, dynamic> json) => _$CreatePostRequestFromJson(json);

@override final  String? title;
@override final  String content;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;
 final  List<CreateAttachmentRequest> _attachments;
@override@JsonKey() List<CreateAttachmentRequest> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}


/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePostRequestCopyWith<_CreatePostRequest> get copyWith => __$CreatePostRequestCopyWithImpl<_CreatePostRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatePostRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePostRequest&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&const DeepCollectionEquality().equals(other.attachments, _attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,content,publishingType,const DeepCollectionEquality().hash(_attachments));
}

@override
String toString() {
    return 'CreatePostRequest(title: $title, content: $content, publishingType: $publishingType, attachments: $attachments)';
}


}

/// @nodoc
abstract mixin class _$CreatePostRequestCopyWith<$Res> implements $CreatePostRequestCopyWith<$Res> {
  factory _$CreatePostRequestCopyWith(_CreatePostRequest value, $Res Function(_CreatePostRequest) _then) = __$CreatePostRequestCopyWithImpl;
@override @useResult
$Res call({
 String? title, String content,@JsonKey(name: 'publishing_type') PublishingType publishingType, List<CreateAttachmentRequest> attachments
});




}
/// @nodoc
class __$CreatePostRequestCopyWithImpl<$Res>
    implements _$CreatePostRequestCopyWith<$Res> {
  __$CreatePostRequestCopyWithImpl(this._self, this._then);

  final _CreatePostRequest _self;
  final $Res Function(_CreatePostRequest) _then;

/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? content = null,Object? publishingType = null,Object? attachments = null,}) {
  return _then(_CreatePostRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<CreateAttachmentRequest>,
  ));
}


}


/// @nodoc
mixin _$CreateAttachmentRequest {

@JsonKey(name: 'attachment_type') AttachmentType get attachmentType;@JsonKey(name: 'habit_log_id') String? get habitLogId;@JsonKey(name: 'learning_id') String? get learningId;@JsonKey(name: 'goal_id') String? get goalId;@JsonKey(name: 'task_id') String? get taskId;@JsonKey(name: 'new_learning') NewLearningRequest? get newLearning;
/// Create a copy of CreateAttachmentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateAttachmentRequestCopyWith<CreateAttachmentRequest> get copyWith => _$CreateAttachmentRequestCopyWithImpl<CreateAttachmentRequest>(this as CreateAttachmentRequest, _$identity);

  /// Serializes this CreateAttachmentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateAttachmentRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateAttachmentRequest&&(identical(other.attachmentType, _this.attachmentType) || other.attachmentType == _this.attachmentType)&&(identical(other.habitLogId, _this.habitLogId) || other.habitLogId == _this.habitLogId)&&(identical(other.learningId, _this.learningId) || other.learningId == _this.learningId)&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.newLearning, _this.newLearning) || other.newLearning == _this.newLearning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateAttachmentRequest;
  return Object.hash(runtimeType,_this.attachmentType,_this.habitLogId,_this.learningId,_this.goalId,_this.taskId,_this.newLearning);
}

@override
String toString() {
  final _this = this as CreateAttachmentRequest;
  return 'CreateAttachmentRequest(attachmentType: ${_this.attachmentType}, habitLogId: ${_this.habitLogId}, learningId: ${_this.learningId}, goalId: ${_this.goalId}, taskId: ${_this.taskId}, newLearning: ${_this.newLearning})';
}


}

/// @nodoc
abstract mixin class $CreateAttachmentRequestCopyWith<$Res>  {
  factory $CreateAttachmentRequestCopyWith(CreateAttachmentRequest value, $Res Function(CreateAttachmentRequest) _then) = _$CreateAttachmentRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'attachment_type') AttachmentType attachmentType,@JsonKey(name: 'habit_log_id') String? habitLogId,@JsonKey(name: 'learning_id') String? learningId,@JsonKey(name: 'goal_id') String? goalId,@JsonKey(name: 'task_id') String? taskId,@JsonKey(name: 'new_learning') NewLearningRequest? newLearning
});


$NewLearningRequestCopyWith<$Res>? get newLearning;

}
/// @nodoc
class _$CreateAttachmentRequestCopyWithImpl<$Res>
    implements $CreateAttachmentRequestCopyWith<$Res> {
  _$CreateAttachmentRequestCopyWithImpl(this._self, this._then);

  final CreateAttachmentRequest _self;
  final $Res Function(CreateAttachmentRequest) _then;

/// Create a copy of CreateAttachmentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attachmentType = null,Object? habitLogId = freezed,Object? learningId = freezed,Object? goalId = freezed,Object? taskId = freezed,Object? newLearning = freezed,}) {
  return _then(CreateAttachmentRequest(
attachmentType: null == attachmentType ? _self.attachmentType : attachmentType // ignore: cast_nullable_to_non_nullable
as AttachmentType,habitLogId: freezed == habitLogId ? _self.habitLogId : habitLogId // ignore: cast_nullable_to_non_nullable
as String?,learningId: freezed == learningId ? _self.learningId : learningId // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,newLearning: freezed == newLearning ? _self.newLearning : newLearning // ignore: cast_nullable_to_non_nullable
as NewLearningRequest?,
  ));
}
/// Create a copy of CreateAttachmentRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewLearningRequestCopyWith<$Res>? get newLearning {
    if (_self.newLearning == null) {
    return null;
  }

  return $NewLearningRequestCopyWith<$Res>(_self.newLearning!, (value) {
    return _then(_self.copyWith(newLearning: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateAttachmentRequest].
extension CreateAttachmentRequestPatterns on CreateAttachmentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateAttachmentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateAttachmentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateAttachmentRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateAttachmentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateAttachmentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateAttachmentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'attachment_type')  AttachmentType attachmentType, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'learning_id')  String? learningId, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'new_learning')  NewLearningRequest? newLearning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateAttachmentRequest() when $default != null:
return $default(_that.attachmentType,_that.habitLogId,_that.learningId,_that.goalId,_that.taskId,_that.newLearning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'attachment_type')  AttachmentType attachmentType, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'learning_id')  String? learningId, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'new_learning')  NewLearningRequest? newLearning)  $default,) {final _that = this;
switch (_that) {
case _CreateAttachmentRequest():
return $default(_that.attachmentType,_that.habitLogId,_that.learningId,_that.goalId,_that.taskId,_that.newLearning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'attachment_type')  AttachmentType attachmentType, @JsonKey(name: 'habit_log_id')  String? habitLogId, @JsonKey(name: 'learning_id')  String? learningId, @JsonKey(name: 'goal_id')  String? goalId, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'new_learning')  NewLearningRequest? newLearning)?  $default,) {final _that = this;
switch (_that) {
case _CreateAttachmentRequest() when $default != null:
return $default(_that.attachmentType,_that.habitLogId,_that.learningId,_that.goalId,_that.taskId,_that.newLearning);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateAttachmentRequest implements CreateAttachmentRequest {
  const _CreateAttachmentRequest({@JsonKey(name: 'attachment_type') required this.attachmentType, @JsonKey(name: 'habit_log_id') this.habitLogId, @JsonKey(name: 'learning_id') this.learningId, @JsonKey(name: 'goal_id') this.goalId, @JsonKey(name: 'task_id') this.taskId, @JsonKey(name: 'new_learning') this.newLearning});
  factory _CreateAttachmentRequest.fromJson(Map<String, dynamic> json) => _$CreateAttachmentRequestFromJson(json);

@override@JsonKey(name: 'attachment_type') final  AttachmentType attachmentType;
@override@JsonKey(name: 'habit_log_id') final  String? habitLogId;
@override@JsonKey(name: 'learning_id') final  String? learningId;
@override@JsonKey(name: 'goal_id') final  String? goalId;
@override@JsonKey(name: 'task_id') final  String? taskId;
@override@JsonKey(name: 'new_learning') final  NewLearningRequest? newLearning;

/// Create a copy of CreateAttachmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateAttachmentRequestCopyWith<_CreateAttachmentRequest> get copyWith => __$CreateAttachmentRequestCopyWithImpl<_CreateAttachmentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateAttachmentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateAttachmentRequest&&(identical(other.attachmentType, attachmentType) || other.attachmentType == attachmentType)&&(identical(other.habitLogId, habitLogId) || other.habitLogId == habitLogId)&&(identical(other.learningId, learningId) || other.learningId == learningId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.newLearning, newLearning) || other.newLearning == newLearning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,attachmentType,habitLogId,learningId,goalId,taskId,newLearning);
}

@override
String toString() {
    return 'CreateAttachmentRequest(attachmentType: $attachmentType, habitLogId: $habitLogId, learningId: $learningId, goalId: $goalId, taskId: $taskId, newLearning: $newLearning)';
}


}

/// @nodoc
abstract mixin class _$CreateAttachmentRequestCopyWith<$Res> implements $CreateAttachmentRequestCopyWith<$Res> {
  factory _$CreateAttachmentRequestCopyWith(_CreateAttachmentRequest value, $Res Function(_CreateAttachmentRequest) _then) = __$CreateAttachmentRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'attachment_type') AttachmentType attachmentType,@JsonKey(name: 'habit_log_id') String? habitLogId,@JsonKey(name: 'learning_id') String? learningId,@JsonKey(name: 'goal_id') String? goalId,@JsonKey(name: 'task_id') String? taskId,@JsonKey(name: 'new_learning') NewLearningRequest? newLearning
});


@override $NewLearningRequestCopyWith<$Res>? get newLearning;

}
/// @nodoc
class __$CreateAttachmentRequestCopyWithImpl<$Res>
    implements _$CreateAttachmentRequestCopyWith<$Res> {
  __$CreateAttachmentRequestCopyWithImpl(this._self, this._then);

  final _CreateAttachmentRequest _self;
  final $Res Function(_CreateAttachmentRequest) _then;

/// Create a copy of CreateAttachmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attachmentType = null,Object? habitLogId = freezed,Object? learningId = freezed,Object? goalId = freezed,Object? taskId = freezed,Object? newLearning = freezed,}) {
  return _then(_CreateAttachmentRequest(
attachmentType: null == attachmentType ? _self.attachmentType : attachmentType // ignore: cast_nullable_to_non_nullable
as AttachmentType,habitLogId: freezed == habitLogId ? _self.habitLogId : habitLogId // ignore: cast_nullable_to_non_nullable
as String?,learningId: freezed == learningId ? _self.learningId : learningId // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,newLearning: freezed == newLearning ? _self.newLearning : newLearning // ignore: cast_nullable_to_non_nullable
as NewLearningRequest?,
  ));
}

/// Create a copy of CreateAttachmentRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewLearningRequestCopyWith<$Res>? get newLearning {
    if (_self.newLearning == null) {
    return null;
  }

  return $NewLearningRequestCopyWith<$Res>(_self.newLearning!, (value) {
    return _then(_self.copyWith(newLearning: value));
  });
}
}


/// @nodoc
mixin _$NewLearningRequest {

 String get title; String? get takeaway; String? get category;
/// Create a copy of NewLearningRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewLearningRequestCopyWith<NewLearningRequest> get copyWith => _$NewLearningRequestCopyWithImpl<NewLearningRequest>(this as NewLearningRequest, _$identity);

  /// Serializes this NewLearningRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NewLearningRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewLearningRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takeaway, _this.takeaway) || other.takeaway == _this.takeaway)&&(identical(other.category, _this.category) || other.category == _this.category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NewLearningRequest;
  return Object.hash(runtimeType,_this.title,_this.takeaway,_this.category);
}

@override
String toString() {
  final _this = this as NewLearningRequest;
  return 'NewLearningRequest(title: ${_this.title}, takeaway: ${_this.takeaway}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $NewLearningRequestCopyWith<$Res>  {
  factory $NewLearningRequestCopyWith(NewLearningRequest value, $Res Function(NewLearningRequest) _then) = _$NewLearningRequestCopyWithImpl;
@useResult
$Res call({
 String title, String? takeaway, String? category
});




}
/// @nodoc
class _$NewLearningRequestCopyWithImpl<$Res>
    implements $NewLearningRequestCopyWith<$Res> {
  _$NewLearningRequestCopyWithImpl(this._self, this._then);

  final NewLearningRequest _self;
  final $Res Function(NewLearningRequest) _then;

/// Create a copy of NewLearningRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? takeaway = freezed,Object? category = freezed,}) {
  return _then(NewLearningRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewLearningRequest].
extension NewLearningRequestPatterns on NewLearningRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewLearningRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewLearningRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewLearningRequest value)  $default,){
final _that = this;
switch (_that) {
case _NewLearningRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewLearningRequest value)?  $default,){
final _that = this;
switch (_that) {
case _NewLearningRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? takeaway,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewLearningRequest() when $default != null:
return $default(_that.title,_that.takeaway,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? takeaway,  String? category)  $default,) {final _that = this;
switch (_that) {
case _NewLearningRequest():
return $default(_that.title,_that.takeaway,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? takeaway,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _NewLearningRequest() when $default != null:
return $default(_that.title,_that.takeaway,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewLearningRequest implements NewLearningRequest {
  const _NewLearningRequest({required this.title, this.takeaway, this.category});
  factory _NewLearningRequest.fromJson(Map<String, dynamic> json) => _$NewLearningRequestFromJson(json);

@override final  String title;
@override final  String? takeaway;
@override final  String? category;

/// Create a copy of NewLearningRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewLearningRequestCopyWith<_NewLearningRequest> get copyWith => __$NewLearningRequestCopyWithImpl<_NewLearningRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewLearningRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewLearningRequest&&(identical(other.title, title) || other.title == title)&&(identical(other.takeaway, takeaway) || other.takeaway == takeaway)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,takeaway,category);
}

@override
String toString() {
    return 'NewLearningRequest(title: $title, takeaway: $takeaway, category: $category)';
}


}

/// @nodoc
abstract mixin class _$NewLearningRequestCopyWith<$Res> implements $NewLearningRequestCopyWith<$Res> {
  factory _$NewLearningRequestCopyWith(_NewLearningRequest value, $Res Function(_NewLearningRequest) _then) = __$NewLearningRequestCopyWithImpl;
@override @useResult
$Res call({
 String title, String? takeaway, String? category
});




}
/// @nodoc
class __$NewLearningRequestCopyWithImpl<$Res>
    implements _$NewLearningRequestCopyWith<$Res> {
  __$NewLearningRequestCopyWithImpl(this._self, this._then);

  final _NewLearningRequest _self;
  final $Res Function(_NewLearningRequest) _then;

/// Create a copy of NewLearningRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? takeaway = freezed,Object? category = freezed,}) {
  return _then(_NewLearningRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
