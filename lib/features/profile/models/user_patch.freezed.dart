// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_patch.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPatch {

@JsonKey(includeIfNull: false) String? get email;@JsonKey(includeIfNull: false) String? get username;@JsonKey(name: 'first_name', includeIfNull: false) String? get firstName;@JsonKey(name: 'last_name', includeIfNull: false) String? get lastName;@JsonKey(includeIfNull: false) String? get bio;@JsonKey(name: 'country_code', includeIfNull: false) String? get countryCode;@JsonKey(name: 'accent_color', includeIfNull: false) AccentColor? get accentColor;@JsonKey(includeIfNull: false) UserTheme? get theme;@JsonKey(includeIfNull: false) String? get timezone;
/// Create a copy of UserPatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPatchCopyWith<UserPatch> get copyWith => _$UserPatchCopyWithImpl<UserPatch>(this as UserPatch, _$identity);

  /// Serializes this UserPatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserPatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPatch&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.accentColor, _this.accentColor) || other.accentColor == _this.accentColor)&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserPatch;
  return Object.hash(runtimeType,_this.email,_this.username,_this.firstName,_this.lastName,_this.bio,_this.countryCode,_this.accentColor,_this.theme,_this.timezone);
}

@override
String toString() {
  final _this = this as UserPatch;
  return 'UserPatch(email: ${_this.email}, username: ${_this.username}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, bio: ${_this.bio}, countryCode: ${_this.countryCode}, accentColor: ${_this.accentColor}, theme: ${_this.theme}, timezone: ${_this.timezone})';
}


}

/// @nodoc
abstract mixin class $UserPatchCopyWith<$Res>  {
  factory $UserPatchCopyWith(UserPatch value, $Res Function(UserPatch) _then) = _$UserPatchCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? email,@JsonKey(includeIfNull: false) String? username,@JsonKey(name: 'first_name', includeIfNull: false) String? firstName,@JsonKey(name: 'last_name', includeIfNull: false) String? lastName,@JsonKey(includeIfNull: false) String? bio,@JsonKey(name: 'country_code', includeIfNull: false) String? countryCode,@JsonKey(name: 'accent_color', includeIfNull: false) AccentColor? accentColor,@JsonKey(includeIfNull: false) UserTheme? theme,@JsonKey(includeIfNull: false) String? timezone
});




}
/// @nodoc
class _$UserPatchCopyWithImpl<$Res>
    implements $UserPatchCopyWith<$Res> {
  _$UserPatchCopyWithImpl(this._self, this._then);

  final UserPatch _self;
  final $Res Function(UserPatch) _then;

/// Create a copy of UserPatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = freezed,Object? username = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? bio = freezed,Object? countryCode = freezed,Object? accentColor = freezed,Object? theme = freezed,Object? timezone = freezed,}) {
  return _then(UserPatch(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,accentColor: freezed == accentColor ? _self.accentColor : accentColor // ignore: cast_nullable_to_non_nullable
as AccentColor?,theme: freezed == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as UserTheme?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPatch].
extension UserPatchPatterns on UserPatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPatch value)  $default,){
final _that = this;
switch (_that) {
case _UserPatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPatch value)?  $default,){
final _that = this;
switch (_that) {
case _UserPatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? email, @JsonKey(includeIfNull: false)  String? username, @JsonKey(name: 'first_name', includeIfNull: false)  String? firstName, @JsonKey(name: 'last_name', includeIfNull: false)  String? lastName, @JsonKey(includeIfNull: false)  String? bio, @JsonKey(name: 'country_code', includeIfNull: false)  String? countryCode, @JsonKey(name: 'accent_color', includeIfNull: false)  AccentColor? accentColor, @JsonKey(includeIfNull: false)  UserTheme? theme, @JsonKey(includeIfNull: false)  String? timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPatch() when $default != null:
return $default(_that.email,_that.username,_that.firstName,_that.lastName,_that.bio,_that.countryCode,_that.accentColor,_that.theme,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? email, @JsonKey(includeIfNull: false)  String? username, @JsonKey(name: 'first_name', includeIfNull: false)  String? firstName, @JsonKey(name: 'last_name', includeIfNull: false)  String? lastName, @JsonKey(includeIfNull: false)  String? bio, @JsonKey(name: 'country_code', includeIfNull: false)  String? countryCode, @JsonKey(name: 'accent_color', includeIfNull: false)  AccentColor? accentColor, @JsonKey(includeIfNull: false)  UserTheme? theme, @JsonKey(includeIfNull: false)  String? timezone)  $default,) {final _that = this;
switch (_that) {
case _UserPatch():
return $default(_that.email,_that.username,_that.firstName,_that.lastName,_that.bio,_that.countryCode,_that.accentColor,_that.theme,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? email, @JsonKey(includeIfNull: false)  String? username, @JsonKey(name: 'first_name', includeIfNull: false)  String? firstName, @JsonKey(name: 'last_name', includeIfNull: false)  String? lastName, @JsonKey(includeIfNull: false)  String? bio, @JsonKey(name: 'country_code', includeIfNull: false)  String? countryCode, @JsonKey(name: 'accent_color', includeIfNull: false)  AccentColor? accentColor, @JsonKey(includeIfNull: false)  UserTheme? theme, @JsonKey(includeIfNull: false)  String? timezone)?  $default,) {final _that = this;
switch (_that) {
case _UserPatch() when $default != null:
return $default(_that.email,_that.username,_that.firstName,_that.lastName,_that.bio,_that.countryCode,_that.accentColor,_that.theme,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserPatch implements UserPatch {
  const _UserPatch({@JsonKey(includeIfNull: false) this.email, @JsonKey(includeIfNull: false) this.username, @JsonKey(name: 'first_name', includeIfNull: false) this.firstName, @JsonKey(name: 'last_name', includeIfNull: false) this.lastName, @JsonKey(includeIfNull: false) this.bio, @JsonKey(name: 'country_code', includeIfNull: false) this.countryCode, @JsonKey(name: 'accent_color', includeIfNull: false) this.accentColor, @JsonKey(includeIfNull: false) this.theme, @JsonKey(includeIfNull: false) this.timezone});
  factory _UserPatch.fromJson(Map<String, dynamic> json) => _$UserPatchFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? email;
@override@JsonKey(includeIfNull: false) final  String? username;
@override@JsonKey(name: 'first_name', includeIfNull: false) final  String? firstName;
@override@JsonKey(name: 'last_name', includeIfNull: false) final  String? lastName;
@override@JsonKey(includeIfNull: false) final  String? bio;
@override@JsonKey(name: 'country_code', includeIfNull: false) final  String? countryCode;
@override@JsonKey(name: 'accent_color', includeIfNull: false) final  AccentColor? accentColor;
@override@JsonKey(includeIfNull: false) final  UserTheme? theme;
@override@JsonKey(includeIfNull: false) final  String? timezone;

/// Create a copy of UserPatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPatchCopyWith<_UserPatch> get copyWith => __$UserPatchCopyWithImpl<_UserPatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPatchToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPatch&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.accentColor, accentColor) || other.accentColor == accentColor)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,username,firstName,lastName,bio,countryCode,accentColor,theme,timezone);
}

@override
String toString() {
    return 'UserPatch(email: $email, username: $username, firstName: $firstName, lastName: $lastName, bio: $bio, countryCode: $countryCode, accentColor: $accentColor, theme: $theme, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$UserPatchCopyWith<$Res> implements $UserPatchCopyWith<$Res> {
  factory _$UserPatchCopyWith(_UserPatch value, $Res Function(_UserPatch) _then) = __$UserPatchCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? email,@JsonKey(includeIfNull: false) String? username,@JsonKey(name: 'first_name', includeIfNull: false) String? firstName,@JsonKey(name: 'last_name', includeIfNull: false) String? lastName,@JsonKey(includeIfNull: false) String? bio,@JsonKey(name: 'country_code', includeIfNull: false) String? countryCode,@JsonKey(name: 'accent_color', includeIfNull: false) AccentColor? accentColor,@JsonKey(includeIfNull: false) UserTheme? theme,@JsonKey(includeIfNull: false) String? timezone
});




}
/// @nodoc
class __$UserPatchCopyWithImpl<$Res>
    implements _$UserPatchCopyWith<$Res> {
  __$UserPatchCopyWithImpl(this._self, this._then);

  final _UserPatch _self;
  final $Res Function(_UserPatch) _then;

/// Create a copy of UserPatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? username = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? bio = freezed,Object? countryCode = freezed,Object? accentColor = freezed,Object? theme = freezed,Object? timezone = freezed,}) {
  return _then(_UserPatch(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,accentColor: freezed == accentColor ? _self.accentColor : accentColor // ignore: cast_nullable_to_non_nullable
as AccentColor?,theme: freezed == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as UserTheme?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
