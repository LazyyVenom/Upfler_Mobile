// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmark_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookmarkItem {

 String get id;@JsonKey(name: 'target_type') BookmarkTarget get targetType;@JsonKey(name: 'target_id') String get targetId;@JsonKey(name: 'created_at') DateTime get createdAt; String? get title; String? get content; NotificationActor? get author;@JsonKey(name: 'category_name') String? get categoryName;
/// Create a copy of BookmarkItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkItemCopyWith<BookmarkItem> get copyWith => _$BookmarkItemCopyWithImpl<BookmarkItem>(this as BookmarkItem, _$identity);

  /// Serializes this BookmarkItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookmarkItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.targetType, _this.targetType) || other.targetType == _this.targetType)&&(identical(other.targetId, _this.targetId) || other.targetId == _this.targetId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookmarkItem;
  return Object.hash(runtimeType,_this.id,_this.targetType,_this.targetId,_this.createdAt,_this.title,_this.content,_this.author,_this.categoryName);
}

@override
String toString() {
  final _this = this as BookmarkItem;
  return 'BookmarkItem(id: ${_this.id}, targetType: ${_this.targetType}, targetId: ${_this.targetId}, createdAt: ${_this.createdAt}, title: ${_this.title}, content: ${_this.content}, author: ${_this.author}, categoryName: ${_this.categoryName})';
}


}

/// @nodoc
abstract mixin class $BookmarkItemCopyWith<$Res>  {
  factory $BookmarkItemCopyWith(BookmarkItem value, $Res Function(BookmarkItem) _then) = _$BookmarkItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'target_type') BookmarkTarget targetType,@JsonKey(name: 'target_id') String targetId,@JsonKey(name: 'created_at') DateTime createdAt, String? title, String? content, NotificationActor? author,@JsonKey(name: 'category_name') String? categoryName
});


$NotificationActorCopyWith<$Res>? get author;

}
/// @nodoc
class _$BookmarkItemCopyWithImpl<$Res>
    implements $BookmarkItemCopyWith<$Res> {
  _$BookmarkItemCopyWithImpl(this._self, this._then);

  final BookmarkItem _self;
  final $Res Function(BookmarkItem) _then;

/// Create a copy of BookmarkItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? targetType = null,Object? targetId = null,Object? createdAt = null,Object? title = freezed,Object? content = freezed,Object? author = freezed,Object? categoryName = freezed,}) {
  return _then(BookmarkItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as BookmarkTarget,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as NotificationActor?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BookmarkItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationActorCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $NotificationActorCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookmarkItem].
extension BookmarkItemPatterns on BookmarkItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarkItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarkItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarkItem value)  $default,){
final _that = this;
switch (_that) {
case _BookmarkItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarkItem value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarkItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'target_type')  BookmarkTarget targetType, @JsonKey(name: 'target_id')  String targetId, @JsonKey(name: 'created_at')  DateTime createdAt,  String? title,  String? content,  NotificationActor? author, @JsonKey(name: 'category_name')  String? categoryName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookmarkItem() when $default != null:
return $default(_that.id,_that.targetType,_that.targetId,_that.createdAt,_that.title,_that.content,_that.author,_that.categoryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'target_type')  BookmarkTarget targetType, @JsonKey(name: 'target_id')  String targetId, @JsonKey(name: 'created_at')  DateTime createdAt,  String? title,  String? content,  NotificationActor? author, @JsonKey(name: 'category_name')  String? categoryName)  $default,) {final _that = this;
switch (_that) {
case _BookmarkItem():
return $default(_that.id,_that.targetType,_that.targetId,_that.createdAt,_that.title,_that.content,_that.author,_that.categoryName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'target_type')  BookmarkTarget targetType, @JsonKey(name: 'target_id')  String targetId, @JsonKey(name: 'created_at')  DateTime createdAt,  String? title,  String? content,  NotificationActor? author, @JsonKey(name: 'category_name')  String? categoryName)?  $default,) {final _that = this;
switch (_that) {
case _BookmarkItem() when $default != null:
return $default(_that.id,_that.targetType,_that.targetId,_that.createdAt,_that.title,_that.content,_that.author,_that.categoryName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookmarkItem implements BookmarkItem {
  const _BookmarkItem({required this.id, @JsonKey(name: 'target_type') required this.targetType, @JsonKey(name: 'target_id') required this.targetId, @JsonKey(name: 'created_at') required this.createdAt, this.title, this.content, this.author, @JsonKey(name: 'category_name') this.categoryName});
  factory _BookmarkItem.fromJson(Map<String, dynamic> json) => _$BookmarkItemFromJson(json);

@override final  String id;
@override@JsonKey(name: 'target_type') final  BookmarkTarget targetType;
@override@JsonKey(name: 'target_id') final  String targetId;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override final  String? title;
@override final  String? content;
@override final  NotificationActor? author;
@override@JsonKey(name: 'category_name') final  String? categoryName;

/// Create a copy of BookmarkItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarkItemCopyWith<_BookmarkItem> get copyWith => __$BookmarkItemCopyWithImpl<_BookmarkItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookmarkItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarkItem&&(identical(other.id, id) || other.id == id)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.author, author) || other.author == author)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,targetType,targetId,createdAt,title,content,author,categoryName);
}

@override
String toString() {
    return 'BookmarkItem(id: $id, targetType: $targetType, targetId: $targetId, createdAt: $createdAt, title: $title, content: $content, author: $author, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class _$BookmarkItemCopyWith<$Res> implements $BookmarkItemCopyWith<$Res> {
  factory _$BookmarkItemCopyWith(_BookmarkItem value, $Res Function(_BookmarkItem) _then) = __$BookmarkItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'target_type') BookmarkTarget targetType,@JsonKey(name: 'target_id') String targetId,@JsonKey(name: 'created_at') DateTime createdAt, String? title, String? content, NotificationActor? author,@JsonKey(name: 'category_name') String? categoryName
});


@override $NotificationActorCopyWith<$Res>? get author;

}
/// @nodoc
class __$BookmarkItemCopyWithImpl<$Res>
    implements _$BookmarkItemCopyWith<$Res> {
  __$BookmarkItemCopyWithImpl(this._self, this._then);

  final _BookmarkItem _self;
  final $Res Function(_BookmarkItem) _then;

/// Create a copy of BookmarkItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? targetType = null,Object? targetId = null,Object? createdAt = null,Object? title = freezed,Object? content = freezed,Object? author = freezed,Object? categoryName = freezed,}) {
  return _then(_BookmarkItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as BookmarkTarget,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as NotificationActor?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BookmarkItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationActorCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $NotificationActorCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

// dart format on
