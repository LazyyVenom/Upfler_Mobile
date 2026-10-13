// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'social_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SocialProfile {

 String get id; String get platform; String get url;
/// Create a copy of SocialProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SocialProfileCopyWith<SocialProfile> get copyWith => _$SocialProfileCopyWithImpl<SocialProfile>(this as SocialProfile, _$identity);

  /// Serializes this SocialProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SocialProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SocialProfile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SocialProfile;
  return Object.hash(runtimeType,_this.id,_this.platform,_this.url);
}

@override
String toString() {
  final _this = this as SocialProfile;
  return 'SocialProfile(id: ${_this.id}, platform: ${_this.platform}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $SocialProfileCopyWith<$Res>  {
  factory $SocialProfileCopyWith(SocialProfile value, $Res Function(SocialProfile) _then) = _$SocialProfileCopyWithImpl;
@useResult
$Res call({
 String id, String platform, String url
});




}
/// @nodoc
class _$SocialProfileCopyWithImpl<$Res>
    implements $SocialProfileCopyWith<$Res> {
  _$SocialProfileCopyWithImpl(this._self, this._then);

  final SocialProfile _self;
  final $Res Function(SocialProfile) _then;

/// Create a copy of SocialProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? platform = null,Object? url = null,}) {
  return _then(SocialProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SocialProfile].
extension SocialProfilePatterns on SocialProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SocialProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SocialProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SocialProfile value)  $default,){
final _that = this;
switch (_that) {
case _SocialProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SocialProfile value)?  $default,){
final _that = this;
switch (_that) {
case _SocialProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String platform,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SocialProfile() when $default != null:
return $default(_that.id,_that.platform,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String platform,  String url)  $default,) {final _that = this;
switch (_that) {
case _SocialProfile():
return $default(_that.id,_that.platform,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String platform,  String url)?  $default,) {final _that = this;
switch (_that) {
case _SocialProfile() when $default != null:
return $default(_that.id,_that.platform,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SocialProfile implements SocialProfile {
  const _SocialProfile({required this.id, required this.platform, required this.url});
  factory _SocialProfile.fromJson(Map<String, dynamic> json) => _$SocialProfileFromJson(json);

@override final  String id;
@override final  String platform;
@override final  String url;

/// Create a copy of SocialProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SocialProfileCopyWith<_SocialProfile> get copyWith => __$SocialProfileCopyWithImpl<_SocialProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SocialProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SocialProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,platform,url);
}

@override
String toString() {
    return 'SocialProfile(id: $id, platform: $platform, url: $url)';
}


}

/// @nodoc
abstract mixin class _$SocialProfileCopyWith<$Res> implements $SocialProfileCopyWith<$Res> {
  factory _$SocialProfileCopyWith(_SocialProfile value, $Res Function(_SocialProfile) _then) = __$SocialProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String platform, String url
});




}
/// @nodoc
class __$SocialProfileCopyWithImpl<$Res>
    implements _$SocialProfileCopyWith<$Res> {
  __$SocialProfileCopyWithImpl(this._self, this._then);

  final _SocialProfile _self;
  final $Res Function(_SocialProfile) _then;

/// Create a copy of SocialProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? platform = null,Object? url = null,}) {
  return _then(_SocialProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
