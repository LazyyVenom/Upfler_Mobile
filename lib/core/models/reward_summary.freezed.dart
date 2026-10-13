// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reward_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RewardSummary {

 int get xp; int get treats;@JsonKey(name: 'pet_xp') int get petXp;@JsonKey(name: 'chest_tier') String? get chestTier;@JsonKey(name: 'leveled_up') bool get leveledUp;@JsonKey(name: 'new_level') int? get newLevel;
/// Create a copy of RewardSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardSummaryCopyWith<RewardSummary> get copyWith => _$RewardSummaryCopyWithImpl<RewardSummary>(this as RewardSummary, _$identity);

  /// Serializes this RewardSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RewardSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardSummary&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&(identical(other.treats, _this.treats) || other.treats == _this.treats)&&(identical(other.petXp, _this.petXp) || other.petXp == _this.petXp)&&(identical(other.chestTier, _this.chestTier) || other.chestTier == _this.chestTier)&&(identical(other.leveledUp, _this.leveledUp) || other.leveledUp == _this.leveledUp)&&(identical(other.newLevel, _this.newLevel) || other.newLevel == _this.newLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RewardSummary;
  return Object.hash(runtimeType,_this.xp,_this.treats,_this.petXp,_this.chestTier,_this.leveledUp,_this.newLevel);
}

@override
String toString() {
  final _this = this as RewardSummary;
  return 'RewardSummary(xp: ${_this.xp}, treats: ${_this.treats}, petXp: ${_this.petXp}, chestTier: ${_this.chestTier}, leveledUp: ${_this.leveledUp}, newLevel: ${_this.newLevel})';
}


}

/// @nodoc
abstract mixin class $RewardSummaryCopyWith<$Res>  {
  factory $RewardSummaryCopyWith(RewardSummary value, $Res Function(RewardSummary) _then) = _$RewardSummaryCopyWithImpl;
@useResult
$Res call({
 int xp, int treats,@JsonKey(name: 'pet_xp') int petXp,@JsonKey(name: 'chest_tier') String? chestTier,@JsonKey(name: 'leveled_up') bool leveledUp,@JsonKey(name: 'new_level') int? newLevel
});




}
/// @nodoc
class _$RewardSummaryCopyWithImpl<$Res>
    implements $RewardSummaryCopyWith<$Res> {
  _$RewardSummaryCopyWithImpl(this._self, this._then);

  final RewardSummary _self;
  final $Res Function(RewardSummary) _then;

/// Create a copy of RewardSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? xp = null,Object? treats = null,Object? petXp = null,Object? chestTier = freezed,Object? leveledUp = null,Object? newLevel = freezed,}) {
  return _then(RewardSummary(
xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,petXp: null == petXp ? _self.petXp : petXp // ignore: cast_nullable_to_non_nullable
as int,chestTier: freezed == chestTier ? _self.chestTier : chestTier // ignore: cast_nullable_to_non_nullable
as String?,leveledUp: null == leveledUp ? _self.leveledUp : leveledUp // ignore: cast_nullable_to_non_nullable
as bool,newLevel: freezed == newLevel ? _self.newLevel : newLevel // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardSummary].
extension RewardSummaryPatterns on RewardSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardSummary value)  $default,){
final _that = this;
switch (_that) {
case _RewardSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardSummary value)?  $default,){
final _that = this;
switch (_that) {
case _RewardSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int xp,  int treats, @JsonKey(name: 'pet_xp')  int petXp, @JsonKey(name: 'chest_tier')  String? chestTier, @JsonKey(name: 'leveled_up')  bool leveledUp, @JsonKey(name: 'new_level')  int? newLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardSummary() when $default != null:
return $default(_that.xp,_that.treats,_that.petXp,_that.chestTier,_that.leveledUp,_that.newLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int xp,  int treats, @JsonKey(name: 'pet_xp')  int petXp, @JsonKey(name: 'chest_tier')  String? chestTier, @JsonKey(name: 'leveled_up')  bool leveledUp, @JsonKey(name: 'new_level')  int? newLevel)  $default,) {final _that = this;
switch (_that) {
case _RewardSummary():
return $default(_that.xp,_that.treats,_that.petXp,_that.chestTier,_that.leveledUp,_that.newLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int xp,  int treats, @JsonKey(name: 'pet_xp')  int petXp, @JsonKey(name: 'chest_tier')  String? chestTier, @JsonKey(name: 'leveled_up')  bool leveledUp, @JsonKey(name: 'new_level')  int? newLevel)?  $default,) {final _that = this;
switch (_that) {
case _RewardSummary() when $default != null:
return $default(_that.xp,_that.treats,_that.petXp,_that.chestTier,_that.leveledUp,_that.newLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardSummary implements RewardSummary {
  const _RewardSummary({required this.xp, required this.treats, @JsonKey(name: 'pet_xp') required this.petXp, @JsonKey(name: 'chest_tier') this.chestTier, @JsonKey(name: 'leveled_up') this.leveledUp = false, @JsonKey(name: 'new_level') this.newLevel});
  factory _RewardSummary.fromJson(Map<String, dynamic> json) => _$RewardSummaryFromJson(json);

@override final  int xp;
@override final  int treats;
@override@JsonKey(name: 'pet_xp') final  int petXp;
@override@JsonKey(name: 'chest_tier') final  String? chestTier;
@override@JsonKey(name: 'leveled_up') final  bool leveledUp;
@override@JsonKey(name: 'new_level') final  int? newLevel;

/// Create a copy of RewardSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardSummaryCopyWith<_RewardSummary> get copyWith => __$RewardSummaryCopyWithImpl<_RewardSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardSummary&&(identical(other.xp, xp) || other.xp == xp)&&(identical(other.treats, treats) || other.treats == treats)&&(identical(other.petXp, petXp) || other.petXp == petXp)&&(identical(other.chestTier, chestTier) || other.chestTier == chestTier)&&(identical(other.leveledUp, leveledUp) || other.leveledUp == leveledUp)&&(identical(other.newLevel, newLevel) || other.newLevel == newLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,xp,treats,petXp,chestTier,leveledUp,newLevel);
}

@override
String toString() {
    return 'RewardSummary(xp: $xp, treats: $treats, petXp: $petXp, chestTier: $chestTier, leveledUp: $leveledUp, newLevel: $newLevel)';
}


}

/// @nodoc
abstract mixin class _$RewardSummaryCopyWith<$Res> implements $RewardSummaryCopyWith<$Res> {
  factory _$RewardSummaryCopyWith(_RewardSummary value, $Res Function(_RewardSummary) _then) = __$RewardSummaryCopyWithImpl;
@override @useResult
$Res call({
 int xp, int treats,@JsonKey(name: 'pet_xp') int petXp,@JsonKey(name: 'chest_tier') String? chestTier,@JsonKey(name: 'leveled_up') bool leveledUp,@JsonKey(name: 'new_level') int? newLevel
});




}
/// @nodoc
class __$RewardSummaryCopyWithImpl<$Res>
    implements _$RewardSummaryCopyWith<$Res> {
  __$RewardSummaryCopyWithImpl(this._self, this._then);

  final _RewardSummary _self;
  final $Res Function(_RewardSummary) _then;

/// Create a copy of RewardSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? xp = null,Object? treats = null,Object? petXp = null,Object? chestTier = freezed,Object? leveledUp = null,Object? newLevel = freezed,}) {
  return _then(_RewardSummary(
xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,petXp: null == petXp ? _self.petXp : petXp // ignore: cast_nullable_to_non_nullable
as int,chestTier: freezed == chestTier ? _self.chestTier : chestTier // ignore: cast_nullable_to_non_nullable
as String?,leveledUp: null == leveledUp ? _self.leveledUp : leveledUp // ignore: cast_nullable_to_non_nullable
as bool,newLevel: freezed == newLevel ? _self.newLevel : newLevel // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
