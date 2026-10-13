// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TreasureCatalog {

 List<ChestConfig> get chests; List<CatalogCard> get cards;
/// Create a copy of TreasureCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasureCatalogCopyWith<TreasureCatalog> get copyWith => _$TreasureCatalogCopyWithImpl<TreasureCatalog>(this as TreasureCatalog, _$identity);

  /// Serializes this TreasureCatalog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TreasureCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasureCatalog&&const DeepCollectionEquality().equals(other.chests, _this.chests)&&const DeepCollectionEquality().equals(other.cards, _this.cards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TreasureCatalog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chests),const DeepCollectionEquality().hash(_this.cards));
}

@override
String toString() {
  final _this = this as TreasureCatalog;
  return 'TreasureCatalog(chests: ${_this.chests}, cards: ${_this.cards})';
}


}

/// @nodoc
abstract mixin class $TreasureCatalogCopyWith<$Res>  {
  factory $TreasureCatalogCopyWith(TreasureCatalog value, $Res Function(TreasureCatalog) _then) = _$TreasureCatalogCopyWithImpl;
@useResult
$Res call({
 List<ChestConfig> chests, List<CatalogCard> cards
});




}
/// @nodoc
class _$TreasureCatalogCopyWithImpl<$Res>
    implements $TreasureCatalogCopyWith<$Res> {
  _$TreasureCatalogCopyWithImpl(this._self, this._then);

  final TreasureCatalog _self;
  final $Res Function(TreasureCatalog) _then;

/// Create a copy of TreasureCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chests = null,Object? cards = null,}) {
  return _then(TreasureCatalog(
chests: null == chests ? _self.chests : chests // ignore: cast_nullable_to_non_nullable
as List<ChestConfig>,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<CatalogCard>,
  ));
}

}


/// Adds pattern-matching-related methods to [TreasureCatalog].
extension TreasureCatalogPatterns on TreasureCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasureCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasureCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasureCatalog value)  $default,){
final _that = this;
switch (_that) {
case _TreasureCatalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasureCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _TreasureCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChestConfig> chests,  List<CatalogCard> cards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasureCatalog() when $default != null:
return $default(_that.chests,_that.cards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChestConfig> chests,  List<CatalogCard> cards)  $default,) {final _that = this;
switch (_that) {
case _TreasureCatalog():
return $default(_that.chests,_that.cards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChestConfig> chests,  List<CatalogCard> cards)?  $default,) {final _that = this;
switch (_that) {
case _TreasureCatalog() when $default != null:
return $default(_that.chests,_that.cards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TreasureCatalog implements TreasureCatalog {
  const _TreasureCatalog({required  List<ChestConfig> chests, required  List<CatalogCard> cards}): _chests = chests,_cards = cards;
  factory _TreasureCatalog.fromJson(Map<String, dynamic> json) => _$TreasureCatalogFromJson(json);

 final  List<ChestConfig> _chests;
@override List<ChestConfig> get chests {
  if (_chests is EqualUnmodifiableListView) return _chests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chests);
}

 final  List<CatalogCard> _cards;
@override List<CatalogCard> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}


/// Create a copy of TreasureCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasureCatalogCopyWith<_TreasureCatalog> get copyWith => __$TreasureCatalogCopyWithImpl<_TreasureCatalog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasureCatalogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasureCatalog&&const DeepCollectionEquality().equals(other.chests, _chests)&&const DeepCollectionEquality().equals(other.cards, _cards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chests),const DeepCollectionEquality().hash(_cards));
}

@override
String toString() {
    return 'TreasureCatalog(chests: $chests, cards: $cards)';
}


}

/// @nodoc
abstract mixin class _$TreasureCatalogCopyWith<$Res> implements $TreasureCatalogCopyWith<$Res> {
  factory _$TreasureCatalogCopyWith(_TreasureCatalog value, $Res Function(_TreasureCatalog) _then) = __$TreasureCatalogCopyWithImpl;
@override @useResult
$Res call({
 List<ChestConfig> chests, List<CatalogCard> cards
});




}
/// @nodoc
class __$TreasureCatalogCopyWithImpl<$Res>
    implements _$TreasureCatalogCopyWith<$Res> {
  __$TreasureCatalogCopyWithImpl(this._self, this._then);

  final _TreasureCatalog _self;
  final $Res Function(_TreasureCatalog) _then;

/// Create a copy of TreasureCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chests = null,Object? cards = null,}) {
  return _then(_TreasureCatalog(
chests: null == chests ? _self._chests : chests // ignore: cast_nullable_to_non_nullable
as List<ChestConfig>,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<CatalogCard>,
  ));
}


}


/// @nodoc
mixin _$ChestConfig {

 ChestTier get tier;@JsonKey(name: 'skin_cards') int get skinCards;@JsonKey(name: 'pet_cards') int get petCards;
/// Create a copy of ChestConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChestConfigCopyWith<ChestConfig> get copyWith => _$ChestConfigCopyWithImpl<ChestConfig>(this as ChestConfig, _$identity);

  /// Serializes this ChestConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChestConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChestConfig&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.skinCards, _this.skinCards) || other.skinCards == _this.skinCards)&&(identical(other.petCards, _this.petCards) || other.petCards == _this.petCards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChestConfig;
  return Object.hash(runtimeType,_this.tier,_this.skinCards,_this.petCards);
}

@override
String toString() {
  final _this = this as ChestConfig;
  return 'ChestConfig(tier: ${_this.tier}, skinCards: ${_this.skinCards}, petCards: ${_this.petCards})';
}


}

/// @nodoc
abstract mixin class $ChestConfigCopyWith<$Res>  {
  factory $ChestConfigCopyWith(ChestConfig value, $Res Function(ChestConfig) _then) = _$ChestConfigCopyWithImpl;
@useResult
$Res call({
 ChestTier tier,@JsonKey(name: 'skin_cards') int skinCards,@JsonKey(name: 'pet_cards') int petCards
});




}
/// @nodoc
class _$ChestConfigCopyWithImpl<$Res>
    implements $ChestConfigCopyWith<$Res> {
  _$ChestConfigCopyWithImpl(this._self, this._then);

  final ChestConfig _self;
  final $Res Function(ChestConfig) _then;

/// Create a copy of ChestConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tier = null,Object? skinCards = null,Object? petCards = null,}) {
  return _then(ChestConfig(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as ChestTier,skinCards: null == skinCards ? _self.skinCards : skinCards // ignore: cast_nullable_to_non_nullable
as int,petCards: null == petCards ? _self.petCards : petCards // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChestConfig].
extension ChestConfigPatterns on ChestConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChestConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChestConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChestConfig value)  $default,){
final _that = this;
switch (_that) {
case _ChestConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChestConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ChestConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChestTier tier, @JsonKey(name: 'skin_cards')  int skinCards, @JsonKey(name: 'pet_cards')  int petCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChestConfig() when $default != null:
return $default(_that.tier,_that.skinCards,_that.petCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChestTier tier, @JsonKey(name: 'skin_cards')  int skinCards, @JsonKey(name: 'pet_cards')  int petCards)  $default,) {final _that = this;
switch (_that) {
case _ChestConfig():
return $default(_that.tier,_that.skinCards,_that.petCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChestTier tier, @JsonKey(name: 'skin_cards')  int skinCards, @JsonKey(name: 'pet_cards')  int petCards)?  $default,) {final _that = this;
switch (_that) {
case _ChestConfig() when $default != null:
return $default(_that.tier,_that.skinCards,_that.petCards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChestConfig implements ChestConfig {
  const _ChestConfig({required this.tier, @JsonKey(name: 'skin_cards') required this.skinCards, @JsonKey(name: 'pet_cards') required this.petCards});
  factory _ChestConfig.fromJson(Map<String, dynamic> json) => _$ChestConfigFromJson(json);

@override final  ChestTier tier;
@override@JsonKey(name: 'skin_cards') final  int skinCards;
@override@JsonKey(name: 'pet_cards') final  int petCards;

/// Create a copy of ChestConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChestConfigCopyWith<_ChestConfig> get copyWith => __$ChestConfigCopyWithImpl<_ChestConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChestConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChestConfig&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.skinCards, skinCards) || other.skinCards == skinCards)&&(identical(other.petCards, petCards) || other.petCards == petCards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tier,skinCards,petCards);
}

@override
String toString() {
    return 'ChestConfig(tier: $tier, skinCards: $skinCards, petCards: $petCards)';
}


}

/// @nodoc
abstract mixin class _$ChestConfigCopyWith<$Res> implements $ChestConfigCopyWith<$Res> {
  factory _$ChestConfigCopyWith(_ChestConfig value, $Res Function(_ChestConfig) _then) = __$ChestConfigCopyWithImpl;
@override @useResult
$Res call({
 ChestTier tier,@JsonKey(name: 'skin_cards') int skinCards,@JsonKey(name: 'pet_cards') int petCards
});




}
/// @nodoc
class __$ChestConfigCopyWithImpl<$Res>
    implements _$ChestConfigCopyWith<$Res> {
  __$ChestConfigCopyWithImpl(this._self, this._then);

  final _ChestConfig _self;
  final $Res Function(_ChestConfig) _then;

/// Create a copy of ChestConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tier = null,Object? skinCards = null,Object? petCards = null,}) {
  return _then(_ChestConfig(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as ChestTier,skinCards: null == skinCards ? _self.skinCards : skinCards // ignore: cast_nullable_to_non_nullable
as int,petCards: null == petCards ? _self.petCards : petCards // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CatalogCard {

 String get id; String get name; String get category; String? get slot;@JsonKey(name: 'target_value') String? get targetValue;@JsonKey(name: 'required_count') int get requiredCount;
/// Create a copy of CatalogCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogCardCopyWith<CatalogCard> get copyWith => _$CatalogCardCopyWithImpl<CatalogCard>(this as CatalogCard, _$identity);

  /// Serializes this CatalogCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogCard&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.requiredCount, _this.requiredCount) || other.requiredCount == _this.requiredCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogCard;
  return Object.hash(runtimeType,_this.id,_this.name,_this.category,_this.slot,_this.targetValue,_this.requiredCount);
}

@override
String toString() {
  final _this = this as CatalogCard;
  return 'CatalogCard(id: ${_this.id}, name: ${_this.name}, category: ${_this.category}, slot: ${_this.slot}, targetValue: ${_this.targetValue}, requiredCount: ${_this.requiredCount})';
}


}

/// @nodoc
abstract mixin class $CatalogCardCopyWith<$Res>  {
  factory $CatalogCardCopyWith(CatalogCard value, $Res Function(CatalogCard) _then) = _$CatalogCardCopyWithImpl;
@useResult
$Res call({
 String id, String name, String category, String? slot,@JsonKey(name: 'target_value') String? targetValue,@JsonKey(name: 'required_count') int requiredCount
});




}
/// @nodoc
class _$CatalogCardCopyWithImpl<$Res>
    implements $CatalogCardCopyWith<$Res> {
  _$CatalogCardCopyWithImpl(this._self, this._then);

  final CatalogCard _self;
  final $Res Function(CatalogCard) _then;

/// Create a copy of CatalogCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? slot = freezed,Object? targetValue = freezed,Object? requiredCount = null,}) {
  return _then(CatalogCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String?,targetValue: freezed == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as String?,requiredCount: null == requiredCount ? _self.requiredCount : requiredCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogCard].
extension CatalogCardPatterns on CatalogCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogCard value)  $default,){
final _that = this;
switch (_that) {
case _CatalogCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogCard value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String category,  String? slot, @JsonKey(name: 'target_value')  String? targetValue, @JsonKey(name: 'required_count')  int requiredCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogCard() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.slot,_that.targetValue,_that.requiredCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String category,  String? slot, @JsonKey(name: 'target_value')  String? targetValue, @JsonKey(name: 'required_count')  int requiredCount)  $default,) {final _that = this;
switch (_that) {
case _CatalogCard():
return $default(_that.id,_that.name,_that.category,_that.slot,_that.targetValue,_that.requiredCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String category,  String? slot, @JsonKey(name: 'target_value')  String? targetValue, @JsonKey(name: 'required_count')  int requiredCount)?  $default,) {final _that = this;
switch (_that) {
case _CatalogCard() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.slot,_that.targetValue,_that.requiredCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogCard implements CatalogCard {
  const _CatalogCard({required this.id, required this.name, required this.category, this.slot, @JsonKey(name: 'target_value') this.targetValue, @JsonKey(name: 'required_count') required this.requiredCount});
  factory _CatalogCard.fromJson(Map<String, dynamic> json) => _$CatalogCardFromJson(json);

@override final  String id;
@override final  String name;
@override final  String category;
@override final  String? slot;
@override@JsonKey(name: 'target_value') final  String? targetValue;
@override@JsonKey(name: 'required_count') final  int requiredCount;

/// Create a copy of CatalogCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogCardCopyWith<_CatalogCard> get copyWith => __$CatalogCardCopyWithImpl<_CatalogCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogCard&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.requiredCount, requiredCount) || other.requiredCount == requiredCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,category,slot,targetValue,requiredCount);
}

@override
String toString() {
    return 'CatalogCard(id: $id, name: $name, category: $category, slot: $slot, targetValue: $targetValue, requiredCount: $requiredCount)';
}


}

/// @nodoc
abstract mixin class _$CatalogCardCopyWith<$Res> implements $CatalogCardCopyWith<$Res> {
  factory _$CatalogCardCopyWith(_CatalogCard value, $Res Function(_CatalogCard) _then) = __$CatalogCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String category, String? slot,@JsonKey(name: 'target_value') String? targetValue,@JsonKey(name: 'required_count') int requiredCount
});




}
/// @nodoc
class __$CatalogCardCopyWithImpl<$Res>
    implements _$CatalogCardCopyWith<$Res> {
  __$CatalogCardCopyWithImpl(this._self, this._then);

  final _CatalogCard _self;
  final $Res Function(_CatalogCard) _then;

/// Create a copy of CatalogCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? slot = freezed,Object? targetValue = freezed,Object? requiredCount = null,}) {
  return _then(_CatalogCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String?,targetValue: freezed == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as String?,requiredCount: null == requiredCount ? _self.requiredCount : requiredCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
