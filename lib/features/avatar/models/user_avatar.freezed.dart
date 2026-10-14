// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_avatar.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserAvatar {

 Map<String, dynamic> get loadout;@JsonKey(name: 'svg_data') String get svgData; int get version;
/// Create a copy of UserAvatar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserAvatarCopyWith<UserAvatar> get copyWith => _$UserAvatarCopyWithImpl<UserAvatar>(this as UserAvatar, _$identity);

  /// Serializes this UserAvatar to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserAvatar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserAvatar&&const DeepCollectionEquality().equals(other.loadout, _this.loadout)&&(identical(other.svgData, _this.svgData) || other.svgData == _this.svgData)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserAvatar;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.loadout),_this.svgData,_this.version);
}

@override
String toString() {
  final _this = this as UserAvatar;
  return 'UserAvatar(loadout: ${_this.loadout}, svgData: ${_this.svgData}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $UserAvatarCopyWith<$Res>  {
  factory $UserAvatarCopyWith(UserAvatar value, $Res Function(UserAvatar) _then) = _$UserAvatarCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> loadout,@JsonKey(name: 'svg_data') String svgData, int version
});




}
/// @nodoc
class _$UserAvatarCopyWithImpl<$Res>
    implements $UserAvatarCopyWith<$Res> {
  _$UserAvatarCopyWithImpl(this._self, this._then);

  final UserAvatar _self;
  final $Res Function(UserAvatar) _then;

/// Create a copy of UserAvatar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadout = null,Object? svgData = null,Object? version = null,}) {
  return _then(UserAvatar(
loadout: null == loadout ? _self.loadout : loadout // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,svgData: null == svgData ? _self.svgData : svgData // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserAvatar].
extension UserAvatarPatterns on UserAvatar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserAvatar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserAvatar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserAvatar value)  $default,){
final _that = this;
switch (_that) {
case _UserAvatar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserAvatar value)?  $default,){
final _that = this;
switch (_that) {
case _UserAvatar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, dynamic> loadout, @JsonKey(name: 'svg_data')  String svgData,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserAvatar() when $default != null:
return $default(_that.loadout,_that.svgData,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, dynamic> loadout, @JsonKey(name: 'svg_data')  String svgData,  int version)  $default,) {final _that = this;
switch (_that) {
case _UserAvatar():
return $default(_that.loadout,_that.svgData,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, dynamic> loadout, @JsonKey(name: 'svg_data')  String svgData,  int version)?  $default,) {final _that = this;
switch (_that) {
case _UserAvatar() when $default != null:
return $default(_that.loadout,_that.svgData,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserAvatar implements UserAvatar {
  const _UserAvatar({required  Map<String, dynamic> loadout, @JsonKey(name: 'svg_data') required this.svgData, required this.version}): _loadout = loadout;
  factory _UserAvatar.fromJson(Map<String, dynamic> json) => _$UserAvatarFromJson(json);

 final  Map<String, dynamic> _loadout;
@override Map<String, dynamic> get loadout {
  if (_loadout is EqualUnmodifiableMapView) return _loadout;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_loadout);
}

@override@JsonKey(name: 'svg_data') final  String svgData;
@override final  int version;

/// Create a copy of UserAvatar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserAvatarCopyWith<_UserAvatar> get copyWith => __$UserAvatarCopyWithImpl<_UserAvatar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserAvatarToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAvatar&&const DeepCollectionEquality().equals(other.loadout, _loadout)&&(identical(other.svgData, svgData) || other.svgData == svgData)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_loadout),svgData,version);
}

@override
String toString() {
    return 'UserAvatar(loadout: $loadout, svgData: $svgData, version: $version)';
}


}

/// @nodoc
abstract mixin class _$UserAvatarCopyWith<$Res> implements $UserAvatarCopyWith<$Res> {
  factory _$UserAvatarCopyWith(_UserAvatar value, $Res Function(_UserAvatar) _then) = __$UserAvatarCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic> loadout,@JsonKey(name: 'svg_data') String svgData, int version
});




}
/// @nodoc
class __$UserAvatarCopyWithImpl<$Res>
    implements _$UserAvatarCopyWith<$Res> {
  __$UserAvatarCopyWithImpl(this._self, this._then);

  final _UserAvatar _self;
  final $Res Function(_UserAvatar) _then;

/// Create a copy of UserAvatar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadout = null,Object? svgData = null,Object? version = null,}) {
  return _then(_UserAvatar(
loadout: null == loadout ? _self._loadout : loadout // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,svgData: null == svgData ? _self.svgData : svgData // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
