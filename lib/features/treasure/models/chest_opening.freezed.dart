// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chest_opening.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChestOpening {

 String get id; ChestTier get tier; List<CardDrop> get drops;@JsonKey(name: 'opened_at') DateTime get openedAt;
/// Create a copy of ChestOpening
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChestOpeningCopyWith<ChestOpening> get copyWith => _$ChestOpeningCopyWithImpl<ChestOpening>(this as ChestOpening, _$identity);

  /// Serializes this ChestOpening to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChestOpening;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChestOpening&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&const DeepCollectionEquality().equals(other.drops, _this.drops)&&(identical(other.openedAt, _this.openedAt) || other.openedAt == _this.openedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChestOpening;
  return Object.hash(runtimeType,_this.id,_this.tier,const DeepCollectionEquality().hash(_this.drops),_this.openedAt);
}

@override
String toString() {
  final _this = this as ChestOpening;
  return 'ChestOpening(id: ${_this.id}, tier: ${_this.tier}, drops: ${_this.drops}, openedAt: ${_this.openedAt})';
}


}

/// @nodoc
abstract mixin class $ChestOpeningCopyWith<$Res>  {
  factory $ChestOpeningCopyWith(ChestOpening value, $Res Function(ChestOpening) _then) = _$ChestOpeningCopyWithImpl;
@useResult
$Res call({
 String id, ChestTier tier, List<CardDrop> drops,@JsonKey(name: 'opened_at') DateTime openedAt
});




}
/// @nodoc
class _$ChestOpeningCopyWithImpl<$Res>
    implements $ChestOpeningCopyWith<$Res> {
  _$ChestOpeningCopyWithImpl(this._self, this._then);

  final ChestOpening _self;
  final $Res Function(ChestOpening) _then;

/// Create a copy of ChestOpening
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tier = null,Object? drops = null,Object? openedAt = null,}) {
  return _then(ChestOpening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as ChestTier,drops: null == drops ? _self.drops : drops // ignore: cast_nullable_to_non_nullable
as List<CardDrop>,openedAt: null == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ChestOpening].
extension ChestOpeningPatterns on ChestOpening {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChestOpening value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChestOpening() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChestOpening value)  $default,){
final _that = this;
switch (_that) {
case _ChestOpening():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChestOpening value)?  $default,){
final _that = this;
switch (_that) {
case _ChestOpening() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  ChestTier tier,  List<CardDrop> drops, @JsonKey(name: 'opened_at')  DateTime openedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChestOpening() when $default != null:
return $default(_that.id,_that.tier,_that.drops,_that.openedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  ChestTier tier,  List<CardDrop> drops, @JsonKey(name: 'opened_at')  DateTime openedAt)  $default,) {final _that = this;
switch (_that) {
case _ChestOpening():
return $default(_that.id,_that.tier,_that.drops,_that.openedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  ChestTier tier,  List<CardDrop> drops, @JsonKey(name: 'opened_at')  DateTime openedAt)?  $default,) {final _that = this;
switch (_that) {
case _ChestOpening() when $default != null:
return $default(_that.id,_that.tier,_that.drops,_that.openedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChestOpening implements ChestOpening {
  const _ChestOpening({required this.id, required this.tier, required  List<CardDrop> drops, @JsonKey(name: 'opened_at') required this.openedAt}): _drops = drops;
  factory _ChestOpening.fromJson(Map<String, dynamic> json) => _$ChestOpeningFromJson(json);

@override final  String id;
@override final  ChestTier tier;
 final  List<CardDrop> _drops;
@override List<CardDrop> get drops {
  if (_drops is EqualUnmodifiableListView) return _drops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_drops);
}

@override@JsonKey(name: 'opened_at') final  DateTime openedAt;

/// Create a copy of ChestOpening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChestOpeningCopyWith<_ChestOpening> get copyWith => __$ChestOpeningCopyWithImpl<_ChestOpening>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChestOpeningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChestOpening&&(identical(other.id, id) || other.id == id)&&(identical(other.tier, tier) || other.tier == tier)&&const DeepCollectionEquality().equals(other.drops, _drops)&&(identical(other.openedAt, openedAt) || other.openedAt == openedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tier,const DeepCollectionEquality().hash(_drops),openedAt);
}

@override
String toString() {
    return 'ChestOpening(id: $id, tier: $tier, drops: $drops, openedAt: $openedAt)';
}


}

/// @nodoc
abstract mixin class _$ChestOpeningCopyWith<$Res> implements $ChestOpeningCopyWith<$Res> {
  factory _$ChestOpeningCopyWith(_ChestOpening value, $Res Function(_ChestOpening) _then) = __$ChestOpeningCopyWithImpl;
@override @useResult
$Res call({
 String id, ChestTier tier, List<CardDrop> drops,@JsonKey(name: 'opened_at') DateTime openedAt
});




}
/// @nodoc
class __$ChestOpeningCopyWithImpl<$Res>
    implements _$ChestOpeningCopyWith<$Res> {
  __$ChestOpeningCopyWithImpl(this._self, this._then);

  final _ChestOpening _self;
  final $Res Function(_ChestOpening) _then;

/// Create a copy of ChestOpening
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tier = null,Object? drops = null,Object? openedAt = null,}) {
  return _then(_ChestOpening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as ChestTier,drops: null == drops ? _self._drops : drops // ignore: cast_nullable_to_non_nullable
as List<CardDrop>,openedAt: null == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
