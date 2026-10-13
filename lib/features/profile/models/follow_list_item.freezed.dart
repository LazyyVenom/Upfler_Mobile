// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FollowListItem {

 String get username; String get name;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'you_follow') bool get youFollow;@JsonKey(name: 'follows_you') bool get followsYou;
/// Create a copy of FollowListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FollowListItemCopyWith<FollowListItem> get copyWith => _$FollowListItemCopyWithImpl<FollowListItem>(this as FollowListItem, _$identity);

  /// Serializes this FollowListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FollowListItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FollowListItem&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.youFollow, _this.youFollow) || other.youFollow == _this.youFollow)&&(identical(other.followsYou, _this.followsYou) || other.followsYou == _this.followsYou));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FollowListItem;
  return Object.hash(runtimeType,_this.username,_this.name,_this.avatarUrl,_this.youFollow,_this.followsYou);
}

@override
String toString() {
  final _this = this as FollowListItem;
  return 'FollowListItem(username: ${_this.username}, name: ${_this.name}, avatarUrl: ${_this.avatarUrl}, youFollow: ${_this.youFollow}, followsYou: ${_this.followsYou})';
}


}

/// @nodoc
abstract mixin class $FollowListItemCopyWith<$Res>  {
  factory $FollowListItemCopyWith(FollowListItem value, $Res Function(FollowListItem) _then) = _$FollowListItemCopyWithImpl;
@useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'you_follow') bool youFollow,@JsonKey(name: 'follows_you') bool followsYou
});




}
/// @nodoc
class _$FollowListItemCopyWithImpl<$Res>
    implements $FollowListItemCopyWith<$Res> {
  _$FollowListItemCopyWithImpl(this._self, this._then);

  final FollowListItem _self;
  final $Res Function(FollowListItem) _then;

/// Create a copy of FollowListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,Object? youFollow = null,Object? followsYou = null,}) {
  return _then(FollowListItem(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,youFollow: null == youFollow ? _self.youFollow : youFollow // ignore: cast_nullable_to_non_nullable
as bool,followsYou: null == followsYou ? _self.followsYou : followsYou // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FollowListItem].
extension FollowListItemPatterns on FollowListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FollowListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FollowListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FollowListItem value)  $default,){
final _that = this;
switch (_that) {
case _FollowListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FollowListItem value)?  $default,){
final _that = this;
switch (_that) {
case _FollowListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'you_follow')  bool youFollow, @JsonKey(name: 'follows_you')  bool followsYou)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FollowListItem() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl,_that.youFollow,_that.followsYou);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'you_follow')  bool youFollow, @JsonKey(name: 'follows_you')  bool followsYou)  $default,) {final _that = this;
switch (_that) {
case _FollowListItem():
return $default(_that.username,_that.name,_that.avatarUrl,_that.youFollow,_that.followsYou);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'you_follow')  bool youFollow, @JsonKey(name: 'follows_you')  bool followsYou)?  $default,) {final _that = this;
switch (_that) {
case _FollowListItem() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl,_that.youFollow,_that.followsYou);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FollowListItem implements FollowListItem {
  const _FollowListItem({required this.username, required this.name, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'you_follow') this.youFollow = false, @JsonKey(name: 'follows_you') this.followsYou = false});
  factory _FollowListItem.fromJson(Map<String, dynamic> json) => _$FollowListItemFromJson(json);

@override final  String username;
@override final  String name;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'you_follow') final  bool youFollow;
@override@JsonKey(name: 'follows_you') final  bool followsYou;

/// Create a copy of FollowListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowListItemCopyWith<_FollowListItem> get copyWith => __$FollowListItemCopyWithImpl<_FollowListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FollowListItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowListItem&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.youFollow, youFollow) || other.youFollow == youFollow)&&(identical(other.followsYou, followsYou) || other.followsYou == followsYou));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,username,name,avatarUrl,youFollow,followsYou);
}

@override
String toString() {
    return 'FollowListItem(username: $username, name: $name, avatarUrl: $avatarUrl, youFollow: $youFollow, followsYou: $followsYou)';
}


}

/// @nodoc
abstract mixin class _$FollowListItemCopyWith<$Res> implements $FollowListItemCopyWith<$Res> {
  factory _$FollowListItemCopyWith(_FollowListItem value, $Res Function(_FollowListItem) _then) = __$FollowListItemCopyWithImpl;
@override @useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'you_follow') bool youFollow,@JsonKey(name: 'follows_you') bool followsYou
});




}
/// @nodoc
class __$FollowListItemCopyWithImpl<$Res>
    implements _$FollowListItemCopyWith<$Res> {
  __$FollowListItemCopyWithImpl(this._self, this._then);

  final _FollowListItem _self;
  final $Res Function(_FollowListItem) _then;

/// Create a copy of FollowListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,Object? youFollow = null,Object? followsYou = null,}) {
  return _then(_FollowListItem(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,youFollow: null == youFollow ? _self.youFollow : youFollow // ignore: cast_nullable_to_non_nullable
as bool,followsYou: null == followsYou ? _self.followsYou : followsYou // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
