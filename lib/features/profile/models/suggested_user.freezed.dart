// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'suggested_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SuggestedUser {

 String get username; String get name;@JsonKey(name: 'avatar_url') String? get avatarUrl; String? get bio;@JsonKey(name: 'xp_points') int get xpPoints;
/// Create a copy of SuggestedUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuggestedUserCopyWith<SuggestedUser> get copyWith => _$SuggestedUserCopyWithImpl<SuggestedUser>(this as SuggestedUser, _$identity);

  /// Serializes this SuggestedUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SuggestedUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuggestedUser&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.xpPoints, _this.xpPoints) || other.xpPoints == _this.xpPoints));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SuggestedUser;
  return Object.hash(runtimeType,_this.username,_this.name,_this.avatarUrl,_this.bio,_this.xpPoints);
}

@override
String toString() {
  final _this = this as SuggestedUser;
  return 'SuggestedUser(username: ${_this.username}, name: ${_this.name}, avatarUrl: ${_this.avatarUrl}, bio: ${_this.bio}, xpPoints: ${_this.xpPoints})';
}


}

/// @nodoc
abstract mixin class $SuggestedUserCopyWith<$Res>  {
  factory $SuggestedUserCopyWith(SuggestedUser value, $Res Function(SuggestedUser) _then) = _$SuggestedUserCopyWithImpl;
@useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl, String? bio,@JsonKey(name: 'xp_points') int xpPoints
});




}
/// @nodoc
class _$SuggestedUserCopyWithImpl<$Res>
    implements $SuggestedUserCopyWith<$Res> {
  _$SuggestedUserCopyWithImpl(this._self, this._then);

  final SuggestedUser _self;
  final $Res Function(SuggestedUser) _then;

/// Create a copy of SuggestedUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,Object? bio = freezed,Object? xpPoints = null,}) {
  return _then(SuggestedUser(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,xpPoints: null == xpPoints ? _self.xpPoints : xpPoints // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SuggestedUser].
extension SuggestedUserPatterns on SuggestedUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuggestedUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuggestedUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuggestedUser value)  $default,){
final _that = this;
switch (_that) {
case _SuggestedUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuggestedUser value)?  $default,){
final _that = this;
switch (_that) {
case _SuggestedUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? bio, @JsonKey(name: 'xp_points')  int xpPoints)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuggestedUser() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl,_that.bio,_that.xpPoints);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? bio, @JsonKey(name: 'xp_points')  int xpPoints)  $default,) {final _that = this;
switch (_that) {
case _SuggestedUser():
return $default(_that.username,_that.name,_that.avatarUrl,_that.bio,_that.xpPoints);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? bio, @JsonKey(name: 'xp_points')  int xpPoints)?  $default,) {final _that = this;
switch (_that) {
case _SuggestedUser() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl,_that.bio,_that.xpPoints);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SuggestedUser implements SuggestedUser {
  const _SuggestedUser({required this.username, required this.name, @JsonKey(name: 'avatar_url') this.avatarUrl, this.bio, @JsonKey(name: 'xp_points') this.xpPoints = 0});
  factory _SuggestedUser.fromJson(Map<String, dynamic> json) => _$SuggestedUserFromJson(json);

@override final  String username;
@override final  String name;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override final  String? bio;
@override@JsonKey(name: 'xp_points') final  int xpPoints;

/// Create a copy of SuggestedUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuggestedUserCopyWith<_SuggestedUser> get copyWith => __$SuggestedUserCopyWithImpl<_SuggestedUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SuggestedUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuggestedUser&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.xpPoints, xpPoints) || other.xpPoints == xpPoints));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,username,name,avatarUrl,bio,xpPoints);
}

@override
String toString() {
    return 'SuggestedUser(username: $username, name: $name, avatarUrl: $avatarUrl, bio: $bio, xpPoints: $xpPoints)';
}


}

/// @nodoc
abstract mixin class _$SuggestedUserCopyWith<$Res> implements $SuggestedUserCopyWith<$Res> {
  factory _$SuggestedUserCopyWith(_SuggestedUser value, $Res Function(_SuggestedUser) _then) = __$SuggestedUserCopyWithImpl;
@override @useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl, String? bio,@JsonKey(name: 'xp_points') int xpPoints
});




}
/// @nodoc
class __$SuggestedUserCopyWithImpl<$Res>
    implements _$SuggestedUserCopyWith<$Res> {
  __$SuggestedUserCopyWithImpl(this._self, this._then);

  final _SuggestedUser _self;
  final $Res Function(_SuggestedUser) _then;

/// Create a copy of SuggestedUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,Object? bio = freezed,Object? xpPoints = null,}) {
  return _then(_SuggestedUser(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,xpPoints: null == xpPoints ? _self.xpPoints : xpPoints // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
