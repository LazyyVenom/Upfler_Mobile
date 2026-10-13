// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_manifest.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AvatarAsset {

 String get slug; String get slot; String get name; String get tier;@JsonKey(name: 'required_value') int get requiredValue;@JsonKey(name: 'color_channel') String? get colorChannel;@JsonKey(name: 'is_unlocked') bool get isUnlocked;
/// Create a copy of AvatarAsset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarAssetCopyWith<AvatarAsset> get copyWith => _$AvatarAssetCopyWithImpl<AvatarAsset>(this as AvatarAsset, _$identity);

  /// Serializes this AvatarAsset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AvatarAsset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarAsset&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.requiredValue, _this.requiredValue) || other.requiredValue == _this.requiredValue)&&(identical(other.colorChannel, _this.colorChannel) || other.colorChannel == _this.colorChannel)&&(identical(other.isUnlocked, _this.isUnlocked) || other.isUnlocked == _this.isUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AvatarAsset;
  return Object.hash(runtimeType,_this.slug,_this.slot,_this.name,_this.tier,_this.requiredValue,_this.colorChannel,_this.isUnlocked);
}

@override
String toString() {
  final _this = this as AvatarAsset;
  return 'AvatarAsset(slug: ${_this.slug}, slot: ${_this.slot}, name: ${_this.name}, tier: ${_this.tier}, requiredValue: ${_this.requiredValue}, colorChannel: ${_this.colorChannel}, isUnlocked: ${_this.isUnlocked})';
}


}

/// @nodoc
abstract mixin class $AvatarAssetCopyWith<$Res>  {
  factory $AvatarAssetCopyWith(AvatarAsset value, $Res Function(AvatarAsset) _then) = _$AvatarAssetCopyWithImpl;
@useResult
$Res call({
 String slug, String slot, String name, String tier,@JsonKey(name: 'required_value') int requiredValue,@JsonKey(name: 'color_channel') String? colorChannel,@JsonKey(name: 'is_unlocked') bool isUnlocked
});




}
/// @nodoc
class _$AvatarAssetCopyWithImpl<$Res>
    implements $AvatarAssetCopyWith<$Res> {
  _$AvatarAssetCopyWithImpl(this._self, this._then);

  final AvatarAsset _self;
  final $Res Function(AvatarAsset) _then;

/// Create a copy of AvatarAsset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? slot = null,Object? name = null,Object? tier = null,Object? requiredValue = null,Object? colorChannel = freezed,Object? isUnlocked = null,}) {
  return _then(AvatarAsset(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,requiredValue: null == requiredValue ? _self.requiredValue : requiredValue // ignore: cast_nullable_to_non_nullable
as int,colorChannel: freezed == colorChannel ? _self.colorChannel : colorChannel // ignore: cast_nullable_to_non_nullable
as String?,isUnlocked: null == isUnlocked ? _self.isUnlocked : isUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarAsset].
extension AvatarAssetPatterns on AvatarAsset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarAsset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarAsset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarAsset value)  $default,){
final _that = this;
switch (_that) {
case _AvatarAsset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarAsset value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarAsset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String slot,  String name,  String tier, @JsonKey(name: 'required_value')  int requiredValue, @JsonKey(name: 'color_channel')  String? colorChannel, @JsonKey(name: 'is_unlocked')  bool isUnlocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarAsset() when $default != null:
return $default(_that.slug,_that.slot,_that.name,_that.tier,_that.requiredValue,_that.colorChannel,_that.isUnlocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String slot,  String name,  String tier, @JsonKey(name: 'required_value')  int requiredValue, @JsonKey(name: 'color_channel')  String? colorChannel, @JsonKey(name: 'is_unlocked')  bool isUnlocked)  $default,) {final _that = this;
switch (_that) {
case _AvatarAsset():
return $default(_that.slug,_that.slot,_that.name,_that.tier,_that.requiredValue,_that.colorChannel,_that.isUnlocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String slot,  String name,  String tier, @JsonKey(name: 'required_value')  int requiredValue, @JsonKey(name: 'color_channel')  String? colorChannel, @JsonKey(name: 'is_unlocked')  bool isUnlocked)?  $default,) {final _that = this;
switch (_that) {
case _AvatarAsset() when $default != null:
return $default(_that.slug,_that.slot,_that.name,_that.tier,_that.requiredValue,_that.colorChannel,_that.isUnlocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvatarAsset implements AvatarAsset {
  const _AvatarAsset({required this.slug, required this.slot, required this.name, required this.tier, @JsonKey(name: 'required_value') this.requiredValue = 0, @JsonKey(name: 'color_channel') this.colorChannel, @JsonKey(name: 'is_unlocked') this.isUnlocked = true});
  factory _AvatarAsset.fromJson(Map<String, dynamic> json) => _$AvatarAssetFromJson(json);

@override final  String slug;
@override final  String slot;
@override final  String name;
@override final  String tier;
@override@JsonKey(name: 'required_value') final  int requiredValue;
@override@JsonKey(name: 'color_channel') final  String? colorChannel;
@override@JsonKey(name: 'is_unlocked') final  bool isUnlocked;

/// Create a copy of AvatarAsset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarAssetCopyWith<_AvatarAsset> get copyWith => __$AvatarAssetCopyWithImpl<_AvatarAsset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvatarAssetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarAsset&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.name, name) || other.name == name)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.requiredValue, requiredValue) || other.requiredValue == requiredValue)&&(identical(other.colorChannel, colorChannel) || other.colorChannel == colorChannel)&&(identical(other.isUnlocked, isUnlocked) || other.isUnlocked == isUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,slot,name,tier,requiredValue,colorChannel,isUnlocked);
}

@override
String toString() {
    return 'AvatarAsset(slug: $slug, slot: $slot, name: $name, tier: $tier, requiredValue: $requiredValue, colorChannel: $colorChannel, isUnlocked: $isUnlocked)';
}


}

/// @nodoc
abstract mixin class _$AvatarAssetCopyWith<$Res> implements $AvatarAssetCopyWith<$Res> {
  factory _$AvatarAssetCopyWith(_AvatarAsset value, $Res Function(_AvatarAsset) _then) = __$AvatarAssetCopyWithImpl;
@override @useResult
$Res call({
 String slug, String slot, String name, String tier,@JsonKey(name: 'required_value') int requiredValue,@JsonKey(name: 'color_channel') String? colorChannel,@JsonKey(name: 'is_unlocked') bool isUnlocked
});




}
/// @nodoc
class __$AvatarAssetCopyWithImpl<$Res>
    implements _$AvatarAssetCopyWith<$Res> {
  __$AvatarAssetCopyWithImpl(this._self, this._then);

  final _AvatarAsset _self;
  final $Res Function(_AvatarAsset) _then;

/// Create a copy of AvatarAsset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? slot = null,Object? name = null,Object? tier = null,Object? requiredValue = null,Object? colorChannel = freezed,Object? isUnlocked = null,}) {
  return _then(_AvatarAsset(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,requiredValue: null == requiredValue ? _self.requiredValue : requiredValue // ignore: cast_nullable_to_non_nullable
as int,colorChannel: freezed == colorChannel ? _self.colorChannel : colorChannel // ignore: cast_nullable_to_non_nullable
as String?,isUnlocked: null == isUnlocked ? _self.isUnlocked : isUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AvatarManifest {

@JsonKey(name: 'items_by_slot') Map<String, List<AvatarAsset>> get itemsBySlot;
/// Create a copy of AvatarManifest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarManifestCopyWith<AvatarManifest> get copyWith => _$AvatarManifestCopyWithImpl<AvatarManifest>(this as AvatarManifest, _$identity);

  /// Serializes this AvatarManifest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AvatarManifest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarManifest&&const DeepCollectionEquality().equals(other.itemsBySlot, _this.itemsBySlot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AvatarManifest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.itemsBySlot));
}

@override
String toString() {
  final _this = this as AvatarManifest;
  return 'AvatarManifest(itemsBySlot: ${_this.itemsBySlot})';
}


}

/// @nodoc
abstract mixin class $AvatarManifestCopyWith<$Res>  {
  factory $AvatarManifestCopyWith(AvatarManifest value, $Res Function(AvatarManifest) _then) = _$AvatarManifestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'items_by_slot') Map<String, List<AvatarAsset>> itemsBySlot
});




}
/// @nodoc
class _$AvatarManifestCopyWithImpl<$Res>
    implements $AvatarManifestCopyWith<$Res> {
  _$AvatarManifestCopyWithImpl(this._self, this._then);

  final AvatarManifest _self;
  final $Res Function(AvatarManifest) _then;

/// Create a copy of AvatarManifest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemsBySlot = null,}) {
  return _then(AvatarManifest(
itemsBySlot: null == itemsBySlot ? _self.itemsBySlot : itemsBySlot // ignore: cast_nullable_to_non_nullable
as Map<String, List<AvatarAsset>>,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarManifest].
extension AvatarManifestPatterns on AvatarManifest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarManifest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarManifest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarManifest value)  $default,){
final _that = this;
switch (_that) {
case _AvatarManifest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarManifest value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarManifest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'items_by_slot')  Map<String, List<AvatarAsset>> itemsBySlot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarManifest() when $default != null:
return $default(_that.itemsBySlot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'items_by_slot')  Map<String, List<AvatarAsset>> itemsBySlot)  $default,) {final _that = this;
switch (_that) {
case _AvatarManifest():
return $default(_that.itemsBySlot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'items_by_slot')  Map<String, List<AvatarAsset>> itemsBySlot)?  $default,) {final _that = this;
switch (_that) {
case _AvatarManifest() when $default != null:
return $default(_that.itemsBySlot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvatarManifest implements AvatarManifest {
  const _AvatarManifest({@JsonKey(name: 'items_by_slot') required  Map<String, List<AvatarAsset>> itemsBySlot}): _itemsBySlot = itemsBySlot;
  factory _AvatarManifest.fromJson(Map<String, dynamic> json) => _$AvatarManifestFromJson(json);

 final  Map<String, List<AvatarAsset>> _itemsBySlot;
@override@JsonKey(name: 'items_by_slot') Map<String, List<AvatarAsset>> get itemsBySlot {
  if (_itemsBySlot is EqualUnmodifiableMapView) return _itemsBySlot;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_itemsBySlot);
}


/// Create a copy of AvatarManifest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarManifestCopyWith<_AvatarManifest> get copyWith => __$AvatarManifestCopyWithImpl<_AvatarManifest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvatarManifestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarManifest&&const DeepCollectionEquality().equals(other.itemsBySlot, _itemsBySlot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_itemsBySlot));
}

@override
String toString() {
    return 'AvatarManifest(itemsBySlot: $itemsBySlot)';
}


}

/// @nodoc
abstract mixin class _$AvatarManifestCopyWith<$Res> implements $AvatarManifestCopyWith<$Res> {
  factory _$AvatarManifestCopyWith(_AvatarManifest value, $Res Function(_AvatarManifest) _then) = __$AvatarManifestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'items_by_slot') Map<String, List<AvatarAsset>> itemsBySlot
});




}
/// @nodoc
class __$AvatarManifestCopyWithImpl<$Res>
    implements _$AvatarManifestCopyWith<$Res> {
  __$AvatarManifestCopyWithImpl(this._self, this._then);

  final _AvatarManifest _self;
  final $Res Function(_AvatarManifest) _then;

/// Create a copy of AvatarManifest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemsBySlot = null,}) {
  return _then(_AvatarManifest(
itemsBySlot: null == itemsBySlot ? _self._itemsBySlot : itemsBySlot // ignore: cast_nullable_to_non_nullable
as Map<String, List<AvatarAsset>>,
  ));
}


}

// dart format on
