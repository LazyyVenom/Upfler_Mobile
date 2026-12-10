// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_post.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedPost {

 String get id;@JsonKey(name: 'user_id') String get userId; String? get title; String get content;@JsonKey(name: 'publishing_type') PublishingType get publishingType;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt; List<PostAttachment> get attachments; PostAuthor get author; ReactionsSummary get reactions;@JsonKey(name: 'user_reactions') UserReactions get userReactions;@JsonKey(name: 'is_bookmarked') bool get isBookmarked;@JsonKey(name: 'comments_count') int get commentsCount; List<String> get mentions;
/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedPostCopyWith<FeedPost> get copyWith => _$FeedPostCopyWithImpl<FeedPost>(this as FeedPost, _$identity);

  /// Serializes this FeedPost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeedPost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedPost&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.reactions, _this.reactions) || other.reactions == _this.reactions)&&(identical(other.userReactions, _this.userReactions) || other.userReactions == _this.userReactions)&&(identical(other.isBookmarked, _this.isBookmarked) || other.isBookmarked == _this.isBookmarked)&&(identical(other.commentsCount, _this.commentsCount) || other.commentsCount == _this.commentsCount)&&const DeepCollectionEquality().equals(other.mentions, _this.mentions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeedPost;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.title,_this.content,_this.publishingType,_this.createdAt,_this.updatedAt,const DeepCollectionEquality().hash(_this.attachments),_this.author,_this.reactions,_this.userReactions,_this.isBookmarked,_this.commentsCount,const DeepCollectionEquality().hash(_this.mentions));
}

@override
String toString() {
  final _this = this as FeedPost;
  return 'FeedPost(id: ${_this.id}, userId: ${_this.userId}, title: ${_this.title}, content: ${_this.content}, publishingType: ${_this.publishingType}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, attachments: ${_this.attachments}, author: ${_this.author}, reactions: ${_this.reactions}, userReactions: ${_this.userReactions}, isBookmarked: ${_this.isBookmarked}, commentsCount: ${_this.commentsCount}, mentions: ${_this.mentions})';
}


}

/// @nodoc
abstract mixin class $FeedPostCopyWith<$Res>  {
  factory $FeedPostCopyWith(FeedPost value, $Res Function(FeedPost) _then) = _$FeedPostCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String? title, String content,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt, List<PostAttachment> attachments, PostAuthor author, ReactionsSummary reactions,@JsonKey(name: 'user_reactions') UserReactions userReactions,@JsonKey(name: 'is_bookmarked') bool isBookmarked,@JsonKey(name: 'comments_count') int commentsCount, List<String> mentions
});


$PostAuthorCopyWith<$Res> get author;$ReactionsSummaryCopyWith<$Res> get reactions;$UserReactionsCopyWith<$Res> get userReactions;

}
/// @nodoc
class _$FeedPostCopyWithImpl<$Res>
    implements $FeedPostCopyWith<$Res> {
  _$FeedPostCopyWithImpl(this._self, this._then);

  final FeedPost _self;
  final $Res Function(FeedPost) _then;

/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = freezed,Object? content = null,Object? publishingType = null,Object? createdAt = null,Object? updatedAt = freezed,Object? attachments = null,Object? author = null,Object? reactions = null,Object? userReactions = null,Object? isBookmarked = null,Object? commentsCount = null,Object? mentions = null,}) {
  return _then(FeedPost(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<PostAttachment>,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as PostAuthor,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as ReactionsSummary,userReactions: null == userReactions ? _self.userReactions : userReactions // ignore: cast_nullable_to_non_nullable
as UserReactions,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,mentions: null == mentions ? _self.mentions : mentions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostAuthorCopyWith<$Res> get author {
  
  return $PostAuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReactionsSummaryCopyWith<$Res> get reactions {
  
  return $ReactionsSummaryCopyWith<$Res>(_self.reactions, (value) {
    return _then(_self.copyWith(reactions: value));
  });
}/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserReactionsCopyWith<$Res> get userReactions {
  
  return $UserReactionsCopyWith<$Res>(_self.userReactions, (value) {
    return _then(_self.copyWith(userReactions: value));
  });
}
}


/// Adds pattern-matching-related methods to [FeedPost].
extension FeedPostPatterns on FeedPost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedPost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedPost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedPost value)  $default,){
final _that = this;
switch (_that) {
case _FeedPost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedPost value)?  $default,){
final _that = this;
switch (_that) {
case _FeedPost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String? title,  String content, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt,  List<PostAttachment> attachments,  PostAuthor author,  ReactionsSummary reactions, @JsonKey(name: 'user_reactions')  UserReactions userReactions, @JsonKey(name: 'is_bookmarked')  bool isBookmarked, @JsonKey(name: 'comments_count')  int commentsCount,  List<String> mentions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedPost() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.content,_that.publishingType,_that.createdAt,_that.updatedAt,_that.attachments,_that.author,_that.reactions,_that.userReactions,_that.isBookmarked,_that.commentsCount,_that.mentions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String? title,  String content, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt,  List<PostAttachment> attachments,  PostAuthor author,  ReactionsSummary reactions, @JsonKey(name: 'user_reactions')  UserReactions userReactions, @JsonKey(name: 'is_bookmarked')  bool isBookmarked, @JsonKey(name: 'comments_count')  int commentsCount,  List<String> mentions)  $default,) {final _that = this;
switch (_that) {
case _FeedPost():
return $default(_that.id,_that.userId,_that.title,_that.content,_that.publishingType,_that.createdAt,_that.updatedAt,_that.attachments,_that.author,_that.reactions,_that.userReactions,_that.isBookmarked,_that.commentsCount,_that.mentions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String? title,  String content, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt,  List<PostAttachment> attachments,  PostAuthor author,  ReactionsSummary reactions, @JsonKey(name: 'user_reactions')  UserReactions userReactions, @JsonKey(name: 'is_bookmarked')  bool isBookmarked, @JsonKey(name: 'comments_count')  int commentsCount,  List<String> mentions)?  $default,) {final _that = this;
switch (_that) {
case _FeedPost() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.content,_that.publishingType,_that.createdAt,_that.updatedAt,_that.attachments,_that.author,_that.reactions,_that.userReactions,_that.isBookmarked,_that.commentsCount,_that.mentions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedPost implements FeedPost {
  const _FeedPost({required this.id, @JsonKey(name: 'user_id') required this.userId, this.title, required this.content, @JsonKey(name: 'publishing_type') required this.publishingType, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt,  List<PostAttachment> attachments = const [], required this.author, this.reactions = const ReactionsSummary(), @JsonKey(name: 'user_reactions') this.userReactions = const UserReactions(), @JsonKey(name: 'is_bookmarked') this.isBookmarked = false, @JsonKey(name: 'comments_count') this.commentsCount = 0,  List<String> mentions = const []}): _attachments = attachments,_mentions = mentions;
  factory _FeedPost.fromJson(Map<String, dynamic> json) => _$FeedPostFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String? title;
@override final  String content;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
 final  List<PostAttachment> _attachments;
@override@JsonKey() List<PostAttachment> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override final  PostAuthor author;
@override@JsonKey() final  ReactionsSummary reactions;
@override@JsonKey(name: 'user_reactions') final  UserReactions userReactions;
@override@JsonKey(name: 'is_bookmarked') final  bool isBookmarked;
@override@JsonKey(name: 'comments_count') final  int commentsCount;
 final  List<String> _mentions;
@override@JsonKey() List<String> get mentions {
  if (_mentions is EqualUnmodifiableListView) return _mentions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mentions);
}


/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedPostCopyWith<_FeedPost> get copyWith => __$FeedPostCopyWithImpl<_FeedPost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedPostToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedPost&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.author, author) || other.author == author)&&(identical(other.reactions, reactions) || other.reactions == reactions)&&(identical(other.userReactions, userReactions) || other.userReactions == userReactions)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked)&&(identical(other.commentsCount, commentsCount) || other.commentsCount == commentsCount)&&const DeepCollectionEquality().equals(other.mentions, _mentions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,title,content,publishingType,createdAt,updatedAt,const DeepCollectionEquality().hash(_attachments),author,reactions,userReactions,isBookmarked,commentsCount,const DeepCollectionEquality().hash(_mentions));
}

@override
String toString() {
    return 'FeedPost(id: $id, userId: $userId, title: $title, content: $content, publishingType: $publishingType, createdAt: $createdAt, updatedAt: $updatedAt, attachments: $attachments, author: $author, reactions: $reactions, userReactions: $userReactions, isBookmarked: $isBookmarked, commentsCount: $commentsCount, mentions: $mentions)';
}


}

/// @nodoc
abstract mixin class _$FeedPostCopyWith<$Res> implements $FeedPostCopyWith<$Res> {
  factory _$FeedPostCopyWith(_FeedPost value, $Res Function(_FeedPost) _then) = __$FeedPostCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String? title, String content,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt, List<PostAttachment> attachments, PostAuthor author, ReactionsSummary reactions,@JsonKey(name: 'user_reactions') UserReactions userReactions,@JsonKey(name: 'is_bookmarked') bool isBookmarked,@JsonKey(name: 'comments_count') int commentsCount, List<String> mentions
});


@override $PostAuthorCopyWith<$Res> get author;@override $ReactionsSummaryCopyWith<$Res> get reactions;@override $UserReactionsCopyWith<$Res> get userReactions;

}
/// @nodoc
class __$FeedPostCopyWithImpl<$Res>
    implements _$FeedPostCopyWith<$Res> {
  __$FeedPostCopyWithImpl(this._self, this._then);

  final _FeedPost _self;
  final $Res Function(_FeedPost) _then;

/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = freezed,Object? content = null,Object? publishingType = null,Object? createdAt = null,Object? updatedAt = freezed,Object? attachments = null,Object? author = null,Object? reactions = null,Object? userReactions = null,Object? isBookmarked = null,Object? commentsCount = null,Object? mentions = null,}) {
  return _then(_FeedPost(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<PostAttachment>,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as PostAuthor,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as ReactionsSummary,userReactions: null == userReactions ? _self.userReactions : userReactions // ignore: cast_nullable_to_non_nullable
as UserReactions,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,mentions: null == mentions ? _self._mentions : mentions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostAuthorCopyWith<$Res> get author {
  
  return $PostAuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReactionsSummaryCopyWith<$Res> get reactions {
  
  return $ReactionsSummaryCopyWith<$Res>(_self.reactions, (value) {
    return _then(_self.copyWith(reactions: value));
  });
}/// Create a copy of FeedPost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserReactionsCopyWith<$Res> get userReactions {
  
  return $UserReactionsCopyWith<$Res>(_self.userReactions, (value) {
    return _then(_self.copyWith(userReactions: value));
  });
}
}

// dart format on
