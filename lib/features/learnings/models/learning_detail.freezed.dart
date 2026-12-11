// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learning_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LearningDetail {

 String get id; String get title; String? get takeaway; String? get category;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt; PostAuthor get author;@JsonKey(name: 'is_owner') bool get isOwner;
/// Create a copy of LearningDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearningDetailCopyWith<LearningDetail> get copyWith => _$LearningDetailCopyWithImpl<LearningDetail>(this as LearningDetail, _$identity);

  /// Serializes this LearningDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LearningDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearningDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takeaway, _this.takeaway) || other.takeaway == _this.takeaway)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.isOwner, _this.isOwner) || other.isOwner == _this.isOwner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LearningDetail;
  return Object.hash(runtimeType,_this.id,_this.title,_this.takeaway,_this.category,_this.publishingType,_this.createdAt,_this.updatedAt,_this.author,_this.isOwner);
}

@override
String toString() {
  final _this = this as LearningDetail;
  return 'LearningDetail(id: ${_this.id}, title: ${_this.title}, takeaway: ${_this.takeaway}, category: ${_this.category}, publishingType: ${_this.publishingType}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, author: ${_this.author}, isOwner: ${_this.isOwner})';
}


}

/// @nodoc
abstract mixin class $LearningDetailCopyWith<$Res>  {
  factory $LearningDetailCopyWith(LearningDetail value, $Res Function(LearningDetail) _then) = _$LearningDetailCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, PostAuthor author,@JsonKey(name: 'is_owner') bool isOwner
});


$PostAuthorCopyWith<$Res> get author;

}
/// @nodoc
class _$LearningDetailCopyWithImpl<$Res>
    implements $LearningDetailCopyWith<$Res> {
  _$LearningDetailCopyWithImpl(this._self, this._then);

  final LearningDetail _self;
  final $Res Function(LearningDetail) _then;

/// Create a copy of LearningDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,Object? createdAt = null,Object? updatedAt = null,Object? author = null,Object? isOwner = null,}) {
  return _then(LearningDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as PostAuthor,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LearningDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostAuthorCopyWith<$Res> get author {
  
  return $PostAuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [LearningDetail].
extension LearningDetailPatterns on LearningDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearningDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearningDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearningDetail value)  $default,){
final _that = this;
switch (_that) {
case _LearningDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearningDetail value)?  $default,){
final _that = this;
switch (_that) {
case _LearningDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  PostAuthor author, @JsonKey(name: 'is_owner')  bool isOwner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearningDetail() when $default != null:
return $default(_that.id,_that.title,_that.takeaway,_that.category,_that.publishingType,_that.createdAt,_that.updatedAt,_that.author,_that.isOwner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  PostAuthor author, @JsonKey(name: 'is_owner')  bool isOwner)  $default,) {final _that = this;
switch (_that) {
case _LearningDetail():
return $default(_that.id,_that.title,_that.takeaway,_that.category,_that.publishingType,_that.createdAt,_that.updatedAt,_that.author,_that.isOwner);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? takeaway,  String? category, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  PostAuthor author, @JsonKey(name: 'is_owner')  bool isOwner)?  $default,) {final _that = this;
switch (_that) {
case _LearningDetail() when $default != null:
return $default(_that.id,_that.title,_that.takeaway,_that.category,_that.publishingType,_that.createdAt,_that.updatedAt,_that.author,_that.isOwner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LearningDetail extends LearningDetail {
  const _LearningDetail({required this.id, required this.title, this.takeaway, this.category, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, required this.author, @JsonKey(name: 'is_owner') this.isOwner = false}): super._();
  factory _LearningDetail.fromJson(Map<String, dynamic> json) => _$LearningDetailFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? takeaway;
@override final  String? category;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override final  PostAuthor author;
@override@JsonKey(name: 'is_owner') final  bool isOwner;

/// Create a copy of LearningDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearningDetailCopyWith<_LearningDetail> get copyWith => __$LearningDetailCopyWithImpl<_LearningDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearningDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearningDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.takeaway, takeaway) || other.takeaway == takeaway)&&(identical(other.category, category) || other.category == category)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.author, author) || other.author == author)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,takeaway,category,publishingType,createdAt,updatedAt,author,isOwner);
}

@override
String toString() {
    return 'LearningDetail(id: $id, title: $title, takeaway: $takeaway, category: $category, publishingType: $publishingType, createdAt: $createdAt, updatedAt: $updatedAt, author: $author, isOwner: $isOwner)';
}


}

/// @nodoc
abstract mixin class _$LearningDetailCopyWith<$Res> implements $LearningDetailCopyWith<$Res> {
  factory _$LearningDetailCopyWith(_LearningDetail value, $Res Function(_LearningDetail) _then) = __$LearningDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? takeaway, String? category,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, PostAuthor author,@JsonKey(name: 'is_owner') bool isOwner
});


@override $PostAuthorCopyWith<$Res> get author;

}
/// @nodoc
class __$LearningDetailCopyWithImpl<$Res>
    implements _$LearningDetailCopyWith<$Res> {
  __$LearningDetailCopyWithImpl(this._self, this._then);

  final _LearningDetail _self;
  final $Res Function(_LearningDetail) _then;

/// Create a copy of LearningDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? takeaway = freezed,Object? category = freezed,Object? publishingType = freezed,Object? createdAt = null,Object? updatedAt = null,Object? author = null,Object? isOwner = null,}) {
  return _then(_LearningDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takeaway: freezed == takeaway ? _self.takeaway : takeaway // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as PostAuthor,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LearningDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostAuthorCopyWith<$Res> get author {
  
  return $PostAuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

// dart format on
