// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_me.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserMe {

 String get email; String? get username;@JsonKey(name: 'first_name') String get firstName;@JsonKey(name: 'last_name') String? get lastName; String? get bio;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'country_code') String? get countryCode;@JsonKey(name: 'xp_points') int get xpPoints;@JsonKey(name: 'accent_color') String? get accentColor; String? get theme; String get timezone;@JsonKey(name: 'has_password') bool get hasPassword;@JsonKey(name: 'social_profiles') List<SocialProfile> get socialProfiles;
/// Create a copy of UserMe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserMeCopyWith<UserMe> get copyWith => _$UserMeCopyWithImpl<UserMe>(this as UserMe, _$identity);

  /// Serializes this UserMe to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserMe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserMe&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.xpPoints, _this.xpPoints) || other.xpPoints == _this.xpPoints)&&(identical(other.accentColor, _this.accentColor) || other.accentColor == _this.accentColor)&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.hasPassword, _this.hasPassword) || other.hasPassword == _this.hasPassword)&&const DeepCollectionEquality().equals(other.socialProfiles, _this.socialProfiles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserMe;
  return Object.hash(runtimeType,_this.email,_this.username,_this.firstName,_this.lastName,_this.bio,_this.avatarUrl,_this.countryCode,_this.xpPoints,_this.accentColor,_this.theme,_this.timezone,_this.hasPassword,const DeepCollectionEquality().hash(_this.socialProfiles));
}

@override
String toString() {
  final _this = this as UserMe;
  return 'UserMe(email: ${_this.email}, username: ${_this.username}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, bio: ${_this.bio}, avatarUrl: ${_this.avatarUrl}, countryCode: ${_this.countryCode}, xpPoints: ${_this.xpPoints}, accentColor: ${_this.accentColor}, theme: ${_this.theme}, timezone: ${_this.timezone}, hasPassword: ${_this.hasPassword}, socialProfiles: ${_this.socialProfiles})';
}


}

/// @nodoc
abstract mixin class $UserMeCopyWith<$Res>  {
  factory $UserMeCopyWith(UserMe value, $Res Function(UserMe) _then) = _$UserMeCopyWithImpl;
@useResult
$Res call({
 String email, String? username,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String? lastName, String? bio,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'country_code') String? countryCode,@JsonKey(name: 'xp_points') int xpPoints,@JsonKey(name: 'accent_color') String? accentColor, String? theme, String timezone,@JsonKey(name: 'has_password') bool hasPassword,@JsonKey(name: 'social_profiles') List<SocialProfile> socialProfiles
});




}
/// @nodoc
class _$UserMeCopyWithImpl<$Res>
    implements $UserMeCopyWith<$Res> {
  _$UserMeCopyWithImpl(this._self, this._then);

  final UserMe _self;
  final $Res Function(UserMe) _then;

/// Create a copy of UserMe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? username = freezed,Object? firstName = null,Object? lastName = freezed,Object? bio = freezed,Object? avatarUrl = freezed,Object? countryCode = freezed,Object? xpPoints = null,Object? accentColor = freezed,Object? theme = freezed,Object? timezone = null,Object? hasPassword = null,Object? socialProfiles = null,}) {
  return _then(UserMe(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,xpPoints: null == xpPoints ? _self.xpPoints : xpPoints // ignore: cast_nullable_to_non_nullable
as int,accentColor: freezed == accentColor ? _self.accentColor : accentColor // ignore: cast_nullable_to_non_nullable
as String?,theme: freezed == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String?,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,hasPassword: null == hasPassword ? _self.hasPassword : hasPassword // ignore: cast_nullable_to_non_nullable
as bool,socialProfiles: null == socialProfiles ? _self.socialProfiles : socialProfiles // ignore: cast_nullable_to_non_nullable
as List<SocialProfile>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserMe].
extension UserMePatterns on UserMe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserMe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserMe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserMe value)  $default,){
final _that = this;
switch (_that) {
case _UserMe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserMe value)?  $default,){
final _that = this;
switch (_that) {
case _UserMe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String? username, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String? lastName,  String? bio, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'country_code')  String? countryCode, @JsonKey(name: 'xp_points')  int xpPoints, @JsonKey(name: 'accent_color')  String? accentColor,  String? theme,  String timezone, @JsonKey(name: 'has_password')  bool hasPassword, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserMe() when $default != null:
return $default(_that.email,_that.username,_that.firstName,_that.lastName,_that.bio,_that.avatarUrl,_that.countryCode,_that.xpPoints,_that.accentColor,_that.theme,_that.timezone,_that.hasPassword,_that.socialProfiles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String? username, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String? lastName,  String? bio, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'country_code')  String? countryCode, @JsonKey(name: 'xp_points')  int xpPoints, @JsonKey(name: 'accent_color')  String? accentColor,  String? theme,  String timezone, @JsonKey(name: 'has_password')  bool hasPassword, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles)  $default,) {final _that = this;
switch (_that) {
case _UserMe():
return $default(_that.email,_that.username,_that.firstName,_that.lastName,_that.bio,_that.avatarUrl,_that.countryCode,_that.xpPoints,_that.accentColor,_that.theme,_that.timezone,_that.hasPassword,_that.socialProfiles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String? username, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String? lastName,  String? bio, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'country_code')  String? countryCode, @JsonKey(name: 'xp_points')  int xpPoints, @JsonKey(name: 'accent_color')  String? accentColor,  String? theme,  String timezone, @JsonKey(name: 'has_password')  bool hasPassword, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles)?  $default,) {final _that = this;
switch (_that) {
case _UserMe() when $default != null:
return $default(_that.email,_that.username,_that.firstName,_that.lastName,_that.bio,_that.avatarUrl,_that.countryCode,_that.xpPoints,_that.accentColor,_that.theme,_that.timezone,_that.hasPassword,_that.socialProfiles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserMe implements UserMe {
  const _UserMe({required this.email, this.username, @JsonKey(name: 'first_name') required this.firstName, @JsonKey(name: 'last_name') this.lastName, this.bio, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'country_code') this.countryCode, @JsonKey(name: 'xp_points') required this.xpPoints, @JsonKey(name: 'accent_color') this.accentColor, this.theme, this.timezone = 'UTC', @JsonKey(name: 'has_password') this.hasPassword = false, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles = const <SocialProfile>[]}): _socialProfiles = socialProfiles;
  factory _UserMe.fromJson(Map<String, dynamic> json) => _$UserMeFromJson(json);

@override final  String email;
@override final  String? username;
@override@JsonKey(name: 'first_name') final  String firstName;
@override@JsonKey(name: 'last_name') final  String? lastName;
@override final  String? bio;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'country_code') final  String? countryCode;
@override@JsonKey(name: 'xp_points') final  int xpPoints;
@override@JsonKey(name: 'accent_color') final  String? accentColor;
@override final  String? theme;
@override@JsonKey() final  String timezone;
@override@JsonKey(name: 'has_password') final  bool hasPassword;
 final  List<SocialProfile> _socialProfiles;
@override@JsonKey(name: 'social_profiles') List<SocialProfile> get socialProfiles {
  if (_socialProfiles is EqualUnmodifiableListView) return _socialProfiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_socialProfiles);
}


/// Create a copy of UserMe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserMeCopyWith<_UserMe> get copyWith => __$UserMeCopyWithImpl<_UserMe>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserMeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserMe&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.xpPoints, xpPoints) || other.xpPoints == xpPoints)&&(identical(other.accentColor, accentColor) || other.accentColor == accentColor)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.hasPassword, hasPassword) || other.hasPassword == hasPassword)&&const DeepCollectionEquality().equals(other.socialProfiles, _socialProfiles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,username,firstName,lastName,bio,avatarUrl,countryCode,xpPoints,accentColor,theme,timezone,hasPassword,const DeepCollectionEquality().hash(_socialProfiles));
}

@override
String toString() {
    return 'UserMe(email: $email, username: $username, firstName: $firstName, lastName: $lastName, bio: $bio, avatarUrl: $avatarUrl, countryCode: $countryCode, xpPoints: $xpPoints, accentColor: $accentColor, theme: $theme, timezone: $timezone, hasPassword: $hasPassword, socialProfiles: $socialProfiles)';
}


}

/// @nodoc
abstract mixin class _$UserMeCopyWith<$Res> implements $UserMeCopyWith<$Res> {
  factory _$UserMeCopyWith(_UserMe value, $Res Function(_UserMe) _then) = __$UserMeCopyWithImpl;
@override @useResult
$Res call({
 String email, String? username,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String? lastName, String? bio,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'country_code') String? countryCode,@JsonKey(name: 'xp_points') int xpPoints,@JsonKey(name: 'accent_color') String? accentColor, String? theme, String timezone,@JsonKey(name: 'has_password') bool hasPassword,@JsonKey(name: 'social_profiles') List<SocialProfile> socialProfiles
});




}
/// @nodoc
class __$UserMeCopyWithImpl<$Res>
    implements _$UserMeCopyWith<$Res> {
  __$UserMeCopyWithImpl(this._self, this._then);

  final _UserMe _self;
  final $Res Function(_UserMe) _then;

/// Create a copy of UserMe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? username = freezed,Object? firstName = null,Object? lastName = freezed,Object? bio = freezed,Object? avatarUrl = freezed,Object? countryCode = freezed,Object? xpPoints = null,Object? accentColor = freezed,Object? theme = freezed,Object? timezone = null,Object? hasPassword = null,Object? socialProfiles = null,}) {
  return _then(_UserMe(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,xpPoints: null == xpPoints ? _self.xpPoints : xpPoints // ignore: cast_nullable_to_non_nullable
as int,accentColor: freezed == accentColor ? _self.accentColor : accentColor // ignore: cast_nullable_to_non_nullable
as String?,theme: freezed == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String?,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,hasPassword: null == hasPassword ? _self.hasPassword : hasPassword // ignore: cast_nullable_to_non_nullable
as bool,socialProfiles: null == socialProfiles ? _self._socialProfiles : socialProfiles // ignore: cast_nullable_to_non_nullable
as List<SocialProfile>,
  ));
}


}

// dart format on
