// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_claim.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyClaim {

 ChestTier get tier;
/// Create a copy of DailyClaim
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyClaimCopyWith<DailyClaim> get copyWith => _$DailyClaimCopyWithImpl<DailyClaim>(this as DailyClaim, _$identity);

  /// Serializes this DailyClaim to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyClaim;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyClaim&&(identical(other.tier, _this.tier) || other.tier == _this.tier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyClaim;
  return Object.hash(runtimeType,_this.tier);
}

@override
String toString() {
  final _this = this as DailyClaim;
  return 'DailyClaim(tier: ${_this.tier})';
}


}

/// @nodoc
abstract mixin class $DailyClaimCopyWith<$Res>  {
  factory $DailyClaimCopyWith(DailyClaim value, $Res Function(DailyClaim) _then) = _$DailyClaimCopyWithImpl;
@useResult
$Res call({
 ChestTier tier
});




}
/// @nodoc
class _$DailyClaimCopyWithImpl<$Res>
    implements $DailyClaimCopyWith<$Res> {
  _$DailyClaimCopyWithImpl(this._self, this._then);

  final DailyClaim _self;
  final $Res Function(DailyClaim) _then;

/// Create a copy of DailyClaim
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tier = null,}) {
  return _then(DailyClaim(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as ChestTier,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyClaim].
extension DailyClaimPatterns on DailyClaim {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyClaim value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyClaim() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyClaim value)  $default,){
final _that = this;
switch (_that) {
case _DailyClaim():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyClaim value)?  $default,){
final _that = this;
switch (_that) {
case _DailyClaim() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChestTier tier)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyClaim() when $default != null:
return $default(_that.tier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChestTier tier)  $default,) {final _that = this;
switch (_that) {
case _DailyClaim():
return $default(_that.tier);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChestTier tier)?  $default,) {final _that = this;
switch (_that) {
case _DailyClaim() when $default != null:
return $default(_that.tier);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyClaim implements DailyClaim {
  const _DailyClaim({required this.tier});
  factory _DailyClaim.fromJson(Map<String, dynamic> json) => _$DailyClaimFromJson(json);

@override final  ChestTier tier;

/// Create a copy of DailyClaim
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyClaimCopyWith<_DailyClaim> get copyWith => __$DailyClaimCopyWithImpl<_DailyClaim>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyClaimToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyClaim&&(identical(other.tier, tier) || other.tier == tier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tier);
}

@override
String toString() {
    return 'DailyClaim(tier: $tier)';
}


}

/// @nodoc
abstract mixin class _$DailyClaimCopyWith<$Res> implements $DailyClaimCopyWith<$Res> {
  factory _$DailyClaimCopyWith(_DailyClaim value, $Res Function(_DailyClaim) _then) = __$DailyClaimCopyWithImpl;
@override @useResult
$Res call({
 ChestTier tier
});




}
/// @nodoc
class __$DailyClaimCopyWithImpl<$Res>
    implements _$DailyClaimCopyWith<$Res> {
  __$DailyClaimCopyWithImpl(this._self, this._then);

  final _DailyClaim _self;
  final $Res Function(_DailyClaim) _then;

/// Create a copy of DailyClaim
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tier = null,}) {
  return _then(_DailyClaim(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as ChestTier,
  ));
}


}

// dart format on
