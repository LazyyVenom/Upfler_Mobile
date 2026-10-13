// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reaction_toggle_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReactionToggleResponse {

@JsonKey(name: 'post_id') String get postId;@JsonKey(name: 'reaction_type') ReactionType get reactionType;@JsonKey(name: 'is_active') bool get isActive; ReactionsSummary get reactions;@JsonKey(name: 'user_reactions') UserReactions get userReactions;
/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReactionToggleResponseCopyWith<ReactionToggleResponse> get copyWith => _$ReactionToggleResponseCopyWithImpl<ReactionToggleResponse>(this as ReactionToggleResponse, _$identity);

  /// Serializes this ReactionToggleResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReactionToggleResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReactionToggleResponse&&(identical(other.postId, _this.postId) || other.postId == _this.postId)&&(identical(other.reactionType, _this.reactionType) || other.reactionType == _this.reactionType)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.reactions, _this.reactions) || other.reactions == _this.reactions)&&(identical(other.userReactions, _this.userReactions) || other.userReactions == _this.userReactions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReactionToggleResponse;
  return Object.hash(runtimeType,_this.postId,_this.reactionType,_this.isActive,_this.reactions,_this.userReactions);
}

@override
String toString() {
  final _this = this as ReactionToggleResponse;
  return 'ReactionToggleResponse(postId: ${_this.postId}, reactionType: ${_this.reactionType}, isActive: ${_this.isActive}, reactions: ${_this.reactions}, userReactions: ${_this.userReactions})';
}


}

/// @nodoc
abstract mixin class $ReactionToggleResponseCopyWith<$Res>  {
  factory $ReactionToggleResponseCopyWith(ReactionToggleResponse value, $Res Function(ReactionToggleResponse) _then) = _$ReactionToggleResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'post_id') String postId,@JsonKey(name: 'reaction_type') ReactionType reactionType,@JsonKey(name: 'is_active') bool isActive, ReactionsSummary reactions,@JsonKey(name: 'user_reactions') UserReactions userReactions
});


$ReactionsSummaryCopyWith<$Res> get reactions;$UserReactionsCopyWith<$Res> get userReactions;

}
/// @nodoc
class _$ReactionToggleResponseCopyWithImpl<$Res>
    implements $ReactionToggleResponseCopyWith<$Res> {
  _$ReactionToggleResponseCopyWithImpl(this._self, this._then);

  final ReactionToggleResponse _self;
  final $Res Function(ReactionToggleResponse) _then;

/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postId = null,Object? reactionType = null,Object? isActive = null,Object? reactions = null,Object? userReactions = null,}) {
  return _then(ReactionToggleResponse(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,reactionType: null == reactionType ? _self.reactionType : reactionType // ignore: cast_nullable_to_non_nullable
as ReactionType,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as ReactionsSummary,userReactions: null == userReactions ? _self.userReactions : userReactions // ignore: cast_nullable_to_non_nullable
as UserReactions,
  ));
}
/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReactionsSummaryCopyWith<$Res> get reactions {
  
  return $ReactionsSummaryCopyWith<$Res>(_self.reactions, (value) {
    return _then(_self.copyWith(reactions: value));
  });
}/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserReactionsCopyWith<$Res> get userReactions {
  
  return $UserReactionsCopyWith<$Res>(_self.userReactions, (value) {
    return _then(_self.copyWith(userReactions: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReactionToggleResponse].
extension ReactionToggleResponsePatterns on ReactionToggleResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReactionToggleResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReactionToggleResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReactionToggleResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReactionToggleResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReactionToggleResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReactionToggleResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'post_id')  String postId, @JsonKey(name: 'reaction_type')  ReactionType reactionType, @JsonKey(name: 'is_active')  bool isActive,  ReactionsSummary reactions, @JsonKey(name: 'user_reactions')  UserReactions userReactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReactionToggleResponse() when $default != null:
return $default(_that.postId,_that.reactionType,_that.isActive,_that.reactions,_that.userReactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'post_id')  String postId, @JsonKey(name: 'reaction_type')  ReactionType reactionType, @JsonKey(name: 'is_active')  bool isActive,  ReactionsSummary reactions, @JsonKey(name: 'user_reactions')  UserReactions userReactions)  $default,) {final _that = this;
switch (_that) {
case _ReactionToggleResponse():
return $default(_that.postId,_that.reactionType,_that.isActive,_that.reactions,_that.userReactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'post_id')  String postId, @JsonKey(name: 'reaction_type')  ReactionType reactionType, @JsonKey(name: 'is_active')  bool isActive,  ReactionsSummary reactions, @JsonKey(name: 'user_reactions')  UserReactions userReactions)?  $default,) {final _that = this;
switch (_that) {
case _ReactionToggleResponse() when $default != null:
return $default(_that.postId,_that.reactionType,_that.isActive,_that.reactions,_that.userReactions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReactionToggleResponse implements ReactionToggleResponse {
  const _ReactionToggleResponse({@JsonKey(name: 'post_id') required this.postId, @JsonKey(name: 'reaction_type') required this.reactionType, @JsonKey(name: 'is_active') required this.isActive, required this.reactions, @JsonKey(name: 'user_reactions') required this.userReactions});
  factory _ReactionToggleResponse.fromJson(Map<String, dynamic> json) => _$ReactionToggleResponseFromJson(json);

@override@JsonKey(name: 'post_id') final  String postId;
@override@JsonKey(name: 'reaction_type') final  ReactionType reactionType;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override final  ReactionsSummary reactions;
@override@JsonKey(name: 'user_reactions') final  UserReactions userReactions;

/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReactionToggleResponseCopyWith<_ReactionToggleResponse> get copyWith => __$ReactionToggleResponseCopyWithImpl<_ReactionToggleResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReactionToggleResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReactionToggleResponse&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.reactionType, reactionType) || other.reactionType == reactionType)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.reactions, reactions) || other.reactions == reactions)&&(identical(other.userReactions, userReactions) || other.userReactions == userReactions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,postId,reactionType,isActive,reactions,userReactions);
}

@override
String toString() {
    return 'ReactionToggleResponse(postId: $postId, reactionType: $reactionType, isActive: $isActive, reactions: $reactions, userReactions: $userReactions)';
}


}

/// @nodoc
abstract mixin class _$ReactionToggleResponseCopyWith<$Res> implements $ReactionToggleResponseCopyWith<$Res> {
  factory _$ReactionToggleResponseCopyWith(_ReactionToggleResponse value, $Res Function(_ReactionToggleResponse) _then) = __$ReactionToggleResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'post_id') String postId,@JsonKey(name: 'reaction_type') ReactionType reactionType,@JsonKey(name: 'is_active') bool isActive, ReactionsSummary reactions,@JsonKey(name: 'user_reactions') UserReactions userReactions
});


@override $ReactionsSummaryCopyWith<$Res> get reactions;@override $UserReactionsCopyWith<$Res> get userReactions;

}
/// @nodoc
class __$ReactionToggleResponseCopyWithImpl<$Res>
    implements _$ReactionToggleResponseCopyWith<$Res> {
  __$ReactionToggleResponseCopyWithImpl(this._self, this._then);

  final _ReactionToggleResponse _self;
  final $Res Function(_ReactionToggleResponse) _then;

/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? reactionType = null,Object? isActive = null,Object? reactions = null,Object? userReactions = null,}) {
  return _then(_ReactionToggleResponse(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,reactionType: null == reactionType ? _self.reactionType : reactionType // ignore: cast_nullable_to_non_nullable
as ReactionType,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as ReactionsSummary,userReactions: null == userReactions ? _self.userReactions : userReactions // ignore: cast_nullable_to_non_nullable
as UserReactions,
  ));
}

/// Create a copy of ReactionToggleResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReactionsSummaryCopyWith<$Res> get reactions {
  
  return $ReactionsSummaryCopyWith<$Res>(_self.reactions, (value) {
    return _then(_self.copyWith(reactions: value));
  });
}/// Create a copy of ReactionToggleResponse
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
