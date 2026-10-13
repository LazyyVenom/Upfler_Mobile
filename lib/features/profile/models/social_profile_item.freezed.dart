// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'social_profile_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SocialProfileItem {

 SocialPlatform get platform; String get url;
/// Create a copy of SocialProfileItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SocialProfileItemCopyWith<SocialProfileItem> get copyWith => _$SocialProfileItemCopyWithImpl<SocialProfileItem>(this as SocialProfileItem, _$identity);

  /// Serializes this SocialProfileItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SocialProfileItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SocialProfileItem&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SocialProfileItem;
  return Object.hash(runtimeType,_this.platform,_this.url);
}

@override
String toString() {
  final _this = this as SocialProfileItem;
  return 'SocialProfileItem(platform: ${_this.platform}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $SocialProfileItemCopyWith<$Res>  {
  factory $SocialProfileItemCopyWith(SocialProfileItem value, $Res Function(SocialProfileItem) _then) = _$SocialProfileItemCopyWithImpl;
@useResult
$Res call({
 SocialPlatform platform, String url
});




}
/// @nodoc
class _$SocialProfileItemCopyWithImpl<$Res>
    implements $SocialProfileItemCopyWith<$Res> {
  _$SocialProfileItemCopyWithImpl(this._self, this._then);

  final SocialProfileItem _self;
  final $Res Function(SocialProfileItem) _then;

/// Create a copy of SocialProfileItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,Object? url = null,}) {
  return _then(SocialProfileItem(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as SocialPlatform,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SocialProfileItem].
extension SocialProfileItemPatterns on SocialProfileItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SocialProfileItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SocialProfileItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SocialProfileItem value)  $default,){
final _that = this;
switch (_that) {
case _SocialProfileItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SocialProfileItem value)?  $default,){
final _that = this;
switch (_that) {
case _SocialProfileItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SocialPlatform platform,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SocialProfileItem() when $default != null:
return $default(_that.platform,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SocialPlatform platform,  String url)  $default,) {final _that = this;
switch (_that) {
case _SocialProfileItem():
return $default(_that.platform,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SocialPlatform platform,  String url)?  $default,) {final _that = this;
switch (_that) {
case _SocialProfileItem() when $default != null:
return $default(_that.platform,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SocialProfileItem implements SocialProfileItem {
  const _SocialProfileItem({required this.platform, required this.url});
  factory _SocialProfileItem.fromJson(Map<String, dynamic> json) => _$SocialProfileItemFromJson(json);

@override final  SocialPlatform platform;
@override final  String url;

/// Create a copy of SocialProfileItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SocialProfileItemCopyWith<_SocialProfileItem> get copyWith => __$SocialProfileItemCopyWithImpl<_SocialProfileItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SocialProfileItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SocialProfileItem&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,platform,url);
}

@override
String toString() {
    return 'SocialProfileItem(platform: $platform, url: $url)';
}


}

/// @nodoc
abstract mixin class _$SocialProfileItemCopyWith<$Res> implements $SocialProfileItemCopyWith<$Res> {
  factory _$SocialProfileItemCopyWith(_SocialProfileItem value, $Res Function(_SocialProfileItem) _then) = __$SocialProfileItemCopyWithImpl;
@override @useResult
$Res call({
 SocialPlatform platform, String url
});




}
/// @nodoc
class __$SocialProfileItemCopyWithImpl<$Res>
    implements _$SocialProfileItemCopyWith<$Res> {
  __$SocialProfileItemCopyWithImpl(this._self, this._then);

  final _SocialProfileItem _self;
  final $Res Function(_SocialProfileItem) _then;

/// Create a copy of SocialProfileItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,Object? url = null,}) {
  return _then(_SocialProfileItem(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as SocialPlatform,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
