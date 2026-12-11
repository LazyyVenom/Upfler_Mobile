// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Learning {

 String get id;@JsonKey(name: 'user_id') String get userId; String get title; String? get takeaway; String? get category;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt; RewardSummary? get rewards;
/// Create a copy of Learning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearningCopyWith<Learning> get copyWith => _$LearningCopyWithImpl<Learning>(this as Learning, _$identity);

  /// Serializes this Learning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Learning;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Learning&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takeaway, _this.takeaway) || other.takeaway == _this.takeaway)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.rewards, _this.rewards) || other.rewards == _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Learning;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.title,_this.takeaway,_this.category,_this.publishingType,_this.createdAt,_this.updatedAt,_this.rewards);
}

@override
String toString() {
  final _this = this as Learning;
  return 'Learning(id: ${_this.id}, userId: ${_this.userId}, title: ${_this.title}, takeaway: ${_this.takeaway}, category: ${_this.category}, publishingType: ${_this.publishingType}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $LearningCopyWith<$Res>  {
  factory $LearningCopyWith(Learning value, $Res Function(Learning) _then) = _$LearningCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, RewardSummary? rewards
});


$RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class _$LearningCopyWithImpl<$Res>
    implements $LearningCopyWith<$Res> {
  _$LearningCopyWithImpl(this._self, this._then);

  final Learning _self;
  final $Res Function(Learning) _then;

/// Create a copy of Learning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,Object? createdAt = null,Object? updatedAt = null,Object? rewards = freezed,}) {
  return _then(Learning(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}
/// Create a copy of Learning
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


/// Adds pattern-matching-related methods to [Learning].
extension LearningPatterns on Learning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Learning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Learning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Learning value)  $default,){
final _that = this;
switch (_that) {
case _Learning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Learning value)?  $default,){
final _that = this;
switch (_that) {
case _Learning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  RewardSummary? rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Learning() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.takeaway,_that.category,_that.publishingType,_that.createdAt,_that.updatedAt,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  RewardSummary? rewards)  $default,) {final _that = this;
switch (_that) {
case _Learning():
return $default(_that.id,_that.userId,_that.title,_that.takeaway,_that.category,_that.publishingType,_that.createdAt,_that.updatedAt,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  RewardSummary? rewards)?  $default,) {final _that = this;
switch (_that) {
case _Learning() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.takeaway,_that.category,_that.publishingType,_that.createdAt,_that.updatedAt,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Learning implements Learning {
  const _Learning({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.title, this.takeaway, this.category, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, this.rewards});
  factory _Learning.fromJson(Map<String, dynamic> json) => _$LearningFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String title;
@override final  String? takeaway;
@override final  String? category;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override final  RewardSummary? rewards;

/// Create a copy of Learning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearningCopyWith<_Learning> get copyWith => __$LearningCopyWithImpl<_Learning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Learning&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.takeaway, takeaway) || other.takeaway == takeaway)&&(identical(other.category, category) || other.category == category)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.rewards, rewards) || other.rewards == rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,title,takeaway,category,publishingType,createdAt,updatedAt,rewards);
}

@override
String toString() {
    return 'Learning(id: $id, userId: $userId, title: $title, takeaway: $takeaway, category: $category, publishingType: $publishingType, createdAt: $createdAt, updatedAt: $updatedAt, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$LearningCopyWith<$Res> implements $LearningCopyWith<$Res> {
  factory _$LearningCopyWith(_Learning value, $Res Function(_Learning) _then) = __$LearningCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, RewardSummary? rewards
});


@override $RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class __$LearningCopyWithImpl<$Res>
    implements _$LearningCopyWith<$Res> {
  __$LearningCopyWithImpl(this._self, this._then);

  final _Learning _self;
  final $Res Function(_Learning) _then;

/// Create a copy of Learning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,Object? createdAt = null,Object? updatedAt = null,Object? rewards = freezed,}) {
  return _then(_Learning(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}

/// Create a copy of Learning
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
mixin _$LearningCreate {

 String get title; String? get takeaway; String? get category;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;
/// Create a copy of LearningCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearningCreateCopyWith<LearningCreate> get copyWith => _$LearningCreateCopyWithImpl<LearningCreate>(this as LearningCreate, _$identity);

  /// Serializes this LearningCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LearningCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearningCreate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takeaway, _this.takeaway) || other.takeaway == _this.takeaway)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LearningCreate;
  return Object.hash(runtimeType,_this.title,_this.takeaway,_this.category,_this.publishingType);
}

@override
String toString() {
  final _this = this as LearningCreate;
  return 'LearningCreate(title: ${_this.title}, takeaway: ${_this.takeaway}, category: ${_this.category}, publishingType: ${_this.publishingType})';
}


}

/// @nodoc
abstract mixin class $LearningCreateCopyWith<$Res>  {
  factory $LearningCreateCopyWith(LearningCreate value, $Res Function(LearningCreate) _then) = _$LearningCreateCopyWithImpl;
@useResult
$Res call({
 String title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType
});




}
/// @nodoc
class _$LearningCreateCopyWithImpl<$Res>
    implements $LearningCreateCopyWith<$Res> {
  _$LearningCreateCopyWithImpl(this._self, this._then);

  final LearningCreate _self;
  final $Res Function(LearningCreate) _then;

/// Create a copy of LearningCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,}) {
  return _then(LearningCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,
  ));
}

}


/// Adds pattern-matching-related methods to [LearningCreate].
extension LearningCreatePatterns on LearningCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearningCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearningCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearningCreate value)  $default,){
final _that = this;
switch (_that) {
case _LearningCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearningCreate value)?  $default,){
final _that = this;
switch (_that) {
case _LearningCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearningCreate() when $default != null:
return $default(_that.title,_that.takeaway,_that.category,_that.publishingType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)  $default,) {final _that = this;
switch (_that) {
case _LearningCreate():
return $default(_that.title,_that.takeaway,_that.category,_that.publishingType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)?  $default,) {final _that = this;
switch (_that) {
case _LearningCreate() when $default != null:
return $default(_that.title,_that.takeaway,_that.category,_that.publishingType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LearningCreate implements LearningCreate {
  const _LearningCreate({required this.title, this.takeaway, this.category, @JsonKey(name: 'publishing_type') this.publishingType});
  factory _LearningCreate.fromJson(Map<String, dynamic> json) => _$LearningCreateFromJson(json);

@override final  String title;
@override final  String? takeaway;
@override final  String? category;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;

/// Create a copy of LearningCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearningCreateCopyWith<_LearningCreate> get copyWith => __$LearningCreateCopyWithImpl<_LearningCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearningCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearningCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.takeaway, takeaway) || other.takeaway == takeaway)&&(identical(other.category, category) || other.category == category)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,takeaway,category,publishingType);
}

@override
String toString() {
    return 'LearningCreate(title: $title, takeaway: $takeaway, category: $category, publishingType: $publishingType)';
}


}

/// @nodoc
abstract mixin class _$LearningCreateCopyWith<$Res> implements $LearningCreateCopyWith<$Res> {
  factory _$LearningCreateCopyWith(_LearningCreate value, $Res Function(_LearningCreate) _then) = __$LearningCreateCopyWithImpl;
@override @useResult
$Res call({
 String title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType
});




}
/// @nodoc
class __$LearningCreateCopyWithImpl<$Res>
    implements _$LearningCreateCopyWith<$Res> {
  __$LearningCreateCopyWithImpl(this._self, this._then);

  final _LearningCreate _self;
  final $Res Function(_LearningCreate) _then;

/// Create a copy of LearningCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,}) {
  return _then(_LearningCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,
  ));
}


}


/// @nodoc
mixin _$LearningUpdate {

 String? get title; String? get takeaway; String? get category;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearTakeaway;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearCategory;
/// Create a copy of LearningUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearningUpdateCopyWith<LearningUpdate> get copyWith => _$LearningUpdateCopyWithImpl<LearningUpdate>(this as LearningUpdate, _$identity);

  /// Serializes this LearningUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LearningUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearningUpdate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takeaway, _this.takeaway) || other.takeaway == _this.takeaway)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.clearTakeaway, _this.clearTakeaway) || other.clearTakeaway == _this.clearTakeaway)&&(identical(other.clearCategory, _this.clearCategory) || other.clearCategory == _this.clearCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LearningUpdate;
  return Object.hash(runtimeType,_this.title,_this.takeaway,_this.category,_this.publishingType,_this.clearTakeaway,_this.clearCategory);
}

@override
String toString() {
  final _this = this as LearningUpdate;
  return 'LearningUpdate(title: ${_this.title}, takeaway: ${_this.takeaway}, category: ${_this.category}, publishingType: ${_this.publishingType}, clearTakeaway: ${_this.clearTakeaway}, clearCategory: ${_this.clearCategory})';
}


}

/// @nodoc
abstract mixin class $LearningUpdateCopyWith<$Res>  {
  factory $LearningUpdateCopyWith(LearningUpdate value, $Res Function(LearningUpdate) _then) = _$LearningUpdateCopyWithImpl;
@useResult
$Res call({
 String? title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(includeToJson: false, includeFromJson: false) bool clearTakeaway,@JsonKey(includeToJson: false, includeFromJson: false) bool clearCategory
});




}
/// @nodoc
class _$LearningUpdateCopyWithImpl<$Res>
    implements $LearningUpdateCopyWith<$Res> {
  _$LearningUpdateCopyWithImpl(this._self, this._then);

  final LearningUpdate _self;
  final $Res Function(LearningUpdate) _then;

/// Create a copy of LearningUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,Object? clearTakeaway = null,Object? clearCategory = null,}) {
  return _then(LearningUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,clearTakeaway: null == clearTakeaway ? _self.clearTakeaway : clearTakeaway // ignore: cast_nullable_to_non_nullable
as bool,clearCategory: null == clearCategory ? _self.clearCategory : clearCategory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LearningUpdate].
extension LearningUpdatePatterns on LearningUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearningUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearningUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearningUpdate value)  $default,){
final _that = this;
switch (_that) {
case _LearningUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearningUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _LearningUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearTakeaway, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearningUpdate() when $default != null:
return $default(_that.title,_that.takeaway,_that.category,_that.publishingType,_that.clearTakeaway,_that.clearCategory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearTakeaway, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearCategory)  $default,) {final _that = this;
switch (_that) {
case _LearningUpdate():
return $default(_that.title,_that.takeaway,_that.category,_that.publishingType,_that.clearTakeaway,_that.clearCategory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearTakeaway, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearCategory)?  $default,) {final _that = this;
switch (_that) {
case _LearningUpdate() when $default != null:
return $default(_that.title,_that.takeaway,_that.category,_that.publishingType,_that.clearTakeaway,_that.clearCategory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LearningUpdate extends LearningUpdate {
  const _LearningUpdate({this.title, this.takeaway, this.category, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(includeToJson: false, includeFromJson: false) this.clearTakeaway = false, @JsonKey(includeToJson: false, includeFromJson: false) this.clearCategory = false}): super._();
  factory _LearningUpdate.fromJson(Map<String, dynamic> json) => _$LearningUpdateFromJson(json);

@override final  String? title;
@override final  String? takeaway;
@override final  String? category;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearTakeaway;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearCategory;

/// Create a copy of LearningUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearningUpdateCopyWith<_LearningUpdate> get copyWith => __$LearningUpdateCopyWithImpl<_LearningUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearningUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearningUpdate&&(identical(other.title, title) || other.title == title)&&(identical(other.takeaway, takeaway) || other.takeaway == takeaway)&&(identical(other.category, category) || other.category == category)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.clearTakeaway, clearTakeaway) || other.clearTakeaway == clearTakeaway)&&(identical(other.clearCategory, clearCategory) || other.clearCategory == clearCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,takeaway,category,publishingType,clearTakeaway,clearCategory);
}

@override
String toString() {
    return 'LearningUpdate(title: $title, takeaway: $takeaway, category: $category, publishingType: $publishingType, clearTakeaway: $clearTakeaway, clearCategory: $clearCategory)';
}


}

/// @nodoc
abstract mixin class _$LearningUpdateCopyWith<$Res> implements $LearningUpdateCopyWith<$Res> {
  factory _$LearningUpdateCopyWith(_LearningUpdate value, $Res Function(_LearningUpdate) _then) = __$LearningUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(includeToJson: false, includeFromJson: false) bool clearTakeaway,@JsonKey(includeToJson: false, includeFromJson: false) bool clearCategory
});




}
/// @nodoc
class __$LearningUpdateCopyWithImpl<$Res>
    implements _$LearningUpdateCopyWith<$Res> {
  __$LearningUpdateCopyWithImpl(this._self, this._then);

  final _LearningUpdate _self;
  final $Res Function(_LearningUpdate) _then;

/// Create a copy of LearningUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,Object? clearTakeaway = null,Object? clearCategory = null,}) {
  return _then(_LearningUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,clearTakeaway: null == clearTakeaway ? _self.clearTakeaway : clearTakeaway // ignore: cast_nullable_to_non_nullable
as bool,clearCategory: null == clearCategory ? _self.clearCategory : clearCategory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
