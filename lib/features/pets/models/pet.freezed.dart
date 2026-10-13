// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Pet {

 String get id;@JsonKey(name: 'species_id') String get speciesId; String get nickname;@JsonKey(name: 'is_primary') bool get isPrimary; int get level; int get xp; int get vitality;@JsonKey(name: 'bond_points') int get bondPoints;@JsonKey(name: 'wisdom_points') int get wisdomPoints;@JsonKey(name: 'spirit_points') int get spiritPoints;@JsonKey(name: 'last_fed_at') DateTime? get lastFedAt;@JsonKey(name: 'last_interacted_at') DateTime? get lastInteractedAt;@JsonKey(name: 'unlocked_at') DateTime get unlockedAt;
/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetCopyWith<Pet> get copyWith => _$PetCopyWithImpl<Pet>(this as Pet, _$identity);

  /// Serializes this Pet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Pet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pet&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.speciesId, _this.speciesId) || other.speciesId == _this.speciesId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.isPrimary, _this.isPrimary) || other.isPrimary == _this.isPrimary)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&(identical(other.vitality, _this.vitality) || other.vitality == _this.vitality)&&(identical(other.bondPoints, _this.bondPoints) || other.bondPoints == _this.bondPoints)&&(identical(other.wisdomPoints, _this.wisdomPoints) || other.wisdomPoints == _this.wisdomPoints)&&(identical(other.spiritPoints, _this.spiritPoints) || other.spiritPoints == _this.spiritPoints)&&(identical(other.lastFedAt, _this.lastFedAt) || other.lastFedAt == _this.lastFedAt)&&(identical(other.lastInteractedAt, _this.lastInteractedAt) || other.lastInteractedAt == _this.lastInteractedAt)&&(identical(other.unlockedAt, _this.unlockedAt) || other.unlockedAt == _this.unlockedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pet;
  return Object.hash(runtimeType,_this.id,_this.speciesId,_this.nickname,_this.isPrimary,_this.level,_this.xp,_this.vitality,_this.bondPoints,_this.wisdomPoints,_this.spiritPoints,_this.lastFedAt,_this.lastInteractedAt,_this.unlockedAt);
}

@override
String toString() {
  final _this = this as Pet;
  return 'Pet(id: ${_this.id}, speciesId: ${_this.speciesId}, nickname: ${_this.nickname}, isPrimary: ${_this.isPrimary}, level: ${_this.level}, xp: ${_this.xp}, vitality: ${_this.vitality}, bondPoints: ${_this.bondPoints}, wisdomPoints: ${_this.wisdomPoints}, spiritPoints: ${_this.spiritPoints}, lastFedAt: ${_this.lastFedAt}, lastInteractedAt: ${_this.lastInteractedAt}, unlockedAt: ${_this.unlockedAt})';
}


}

/// @nodoc
abstract mixin class $PetCopyWith<$Res>  {
  factory $PetCopyWith(Pet value, $Res Function(Pet) _then) = _$PetCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'species_id') String speciesId, String nickname,@JsonKey(name: 'is_primary') bool isPrimary, int level, int xp, int vitality,@JsonKey(name: 'bond_points') int bondPoints,@JsonKey(name: 'wisdom_points') int wisdomPoints,@JsonKey(name: 'spirit_points') int spiritPoints,@JsonKey(name: 'last_fed_at') DateTime? lastFedAt,@JsonKey(name: 'last_interacted_at') DateTime? lastInteractedAt,@JsonKey(name: 'unlocked_at') DateTime unlockedAt
});




}
/// @nodoc
class _$PetCopyWithImpl<$Res>
    implements $PetCopyWith<$Res> {
  _$PetCopyWithImpl(this._self, this._then);

  final Pet _self;
  final $Res Function(Pet) _then;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? speciesId = null,Object? nickname = null,Object? isPrimary = null,Object? level = null,Object? xp = null,Object? vitality = null,Object? bondPoints = null,Object? wisdomPoints = null,Object? spiritPoints = null,Object? lastFedAt = freezed,Object? lastInteractedAt = freezed,Object? unlockedAt = null,}) {
  return _then(Pet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,speciesId: null == speciesId ? _self.speciesId : speciesId // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,bondPoints: null == bondPoints ? _self.bondPoints : bondPoints // ignore: cast_nullable_to_non_nullable
as int,wisdomPoints: null == wisdomPoints ? _self.wisdomPoints : wisdomPoints // ignore: cast_nullable_to_non_nullable
as int,spiritPoints: null == spiritPoints ? _self.spiritPoints : spiritPoints // ignore: cast_nullable_to_non_nullable
as int,lastFedAt: freezed == lastFedAt ? _self.lastFedAt : lastFedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastInteractedAt: freezed == lastInteractedAt ? _self.lastInteractedAt : lastInteractedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,unlockedAt: null == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Pet].
extension PetPatterns on Pet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pet value)  $default,){
final _that = this;
switch (_that) {
case _Pet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pet value)?  $default,){
final _that = this;
switch (_that) {
case _Pet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'species_id')  String speciesId,  String nickname, @JsonKey(name: 'is_primary')  bool isPrimary,  int level,  int xp,  int vitality, @JsonKey(name: 'bond_points')  int bondPoints, @JsonKey(name: 'wisdom_points')  int wisdomPoints, @JsonKey(name: 'spirit_points')  int spiritPoints, @JsonKey(name: 'last_fed_at')  DateTime? lastFedAt, @JsonKey(name: 'last_interacted_at')  DateTime? lastInteractedAt, @JsonKey(name: 'unlocked_at')  DateTime unlockedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pet() when $default != null:
return $default(_that.id,_that.speciesId,_that.nickname,_that.isPrimary,_that.level,_that.xp,_that.vitality,_that.bondPoints,_that.wisdomPoints,_that.spiritPoints,_that.lastFedAt,_that.lastInteractedAt,_that.unlockedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'species_id')  String speciesId,  String nickname, @JsonKey(name: 'is_primary')  bool isPrimary,  int level,  int xp,  int vitality, @JsonKey(name: 'bond_points')  int bondPoints, @JsonKey(name: 'wisdom_points')  int wisdomPoints, @JsonKey(name: 'spirit_points')  int spiritPoints, @JsonKey(name: 'last_fed_at')  DateTime? lastFedAt, @JsonKey(name: 'last_interacted_at')  DateTime? lastInteractedAt, @JsonKey(name: 'unlocked_at')  DateTime unlockedAt)  $default,) {final _that = this;
switch (_that) {
case _Pet():
return $default(_that.id,_that.speciesId,_that.nickname,_that.isPrimary,_that.level,_that.xp,_that.vitality,_that.bondPoints,_that.wisdomPoints,_that.spiritPoints,_that.lastFedAt,_that.lastInteractedAt,_that.unlockedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'species_id')  String speciesId,  String nickname, @JsonKey(name: 'is_primary')  bool isPrimary,  int level,  int xp,  int vitality, @JsonKey(name: 'bond_points')  int bondPoints, @JsonKey(name: 'wisdom_points')  int wisdomPoints, @JsonKey(name: 'spirit_points')  int spiritPoints, @JsonKey(name: 'last_fed_at')  DateTime? lastFedAt, @JsonKey(name: 'last_interacted_at')  DateTime? lastInteractedAt, @JsonKey(name: 'unlocked_at')  DateTime unlockedAt)?  $default,) {final _that = this;
switch (_that) {
case _Pet() when $default != null:
return $default(_that.id,_that.speciesId,_that.nickname,_that.isPrimary,_that.level,_that.xp,_that.vitality,_that.bondPoints,_that.wisdomPoints,_that.spiritPoints,_that.lastFedAt,_that.lastInteractedAt,_that.unlockedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pet implements Pet {
  const _Pet({required this.id, @JsonKey(name: 'species_id') required this.speciesId, required this.nickname, @JsonKey(name: 'is_primary') required this.isPrimary, required this.level, required this.xp, required this.vitality, @JsonKey(name: 'bond_points') required this.bondPoints, @JsonKey(name: 'wisdom_points') required this.wisdomPoints, @JsonKey(name: 'spirit_points') required this.spiritPoints, @JsonKey(name: 'last_fed_at') this.lastFedAt, @JsonKey(name: 'last_interacted_at') this.lastInteractedAt, @JsonKey(name: 'unlocked_at') required this.unlockedAt});
  factory _Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);

@override final  String id;
@override@JsonKey(name: 'species_id') final  String speciesId;
@override final  String nickname;
@override@JsonKey(name: 'is_primary') final  bool isPrimary;
@override final  int level;
@override final  int xp;
@override final  int vitality;
@override@JsonKey(name: 'bond_points') final  int bondPoints;
@override@JsonKey(name: 'wisdom_points') final  int wisdomPoints;
@override@JsonKey(name: 'spirit_points') final  int spiritPoints;
@override@JsonKey(name: 'last_fed_at') final  DateTime? lastFedAt;
@override@JsonKey(name: 'last_interacted_at') final  DateTime? lastInteractedAt;
@override@JsonKey(name: 'unlocked_at') final  DateTime unlockedAt;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetCopyWith<_Pet> get copyWith => __$PetCopyWithImpl<_Pet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pet&&(identical(other.id, id) || other.id == id)&&(identical(other.speciesId, speciesId) || other.speciesId == speciesId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary)&&(identical(other.level, level) || other.level == level)&&(identical(other.xp, xp) || other.xp == xp)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.bondPoints, bondPoints) || other.bondPoints == bondPoints)&&(identical(other.wisdomPoints, wisdomPoints) || other.wisdomPoints == wisdomPoints)&&(identical(other.spiritPoints, spiritPoints) || other.spiritPoints == spiritPoints)&&(identical(other.lastFedAt, lastFedAt) || other.lastFedAt == lastFedAt)&&(identical(other.lastInteractedAt, lastInteractedAt) || other.lastInteractedAt == lastInteractedAt)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,speciesId,nickname,isPrimary,level,xp,vitality,bondPoints,wisdomPoints,spiritPoints,lastFedAt,lastInteractedAt,unlockedAt);
}

@override
String toString() {
    return 'Pet(id: $id, speciesId: $speciesId, nickname: $nickname, isPrimary: $isPrimary, level: $level, xp: $xp, vitality: $vitality, bondPoints: $bondPoints, wisdomPoints: $wisdomPoints, spiritPoints: $spiritPoints, lastFedAt: $lastFedAt, lastInteractedAt: $lastInteractedAt, unlockedAt: $unlockedAt)';
}


}

/// @nodoc
abstract mixin class _$PetCopyWith<$Res> implements $PetCopyWith<$Res> {
  factory _$PetCopyWith(_Pet value, $Res Function(_Pet) _then) = __$PetCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'species_id') String speciesId, String nickname,@JsonKey(name: 'is_primary') bool isPrimary, int level, int xp, int vitality,@JsonKey(name: 'bond_points') int bondPoints,@JsonKey(name: 'wisdom_points') int wisdomPoints,@JsonKey(name: 'spirit_points') int spiritPoints,@JsonKey(name: 'last_fed_at') DateTime? lastFedAt,@JsonKey(name: 'last_interacted_at') DateTime? lastInteractedAt,@JsonKey(name: 'unlocked_at') DateTime unlockedAt
});




}
/// @nodoc
class __$PetCopyWithImpl<$Res>
    implements _$PetCopyWith<$Res> {
  __$PetCopyWithImpl(this._self, this._then);

  final _Pet _self;
  final $Res Function(_Pet) _then;

/// Create a copy of Pet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? speciesId = null,Object? nickname = null,Object? isPrimary = null,Object? level = null,Object? xp = null,Object? vitality = null,Object? bondPoints = null,Object? wisdomPoints = null,Object? spiritPoints = null,Object? lastFedAt = freezed,Object? lastInteractedAt = freezed,Object? unlockedAt = null,}) {
  return _then(_Pet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,speciesId: null == speciesId ? _self.speciesId : speciesId // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,bondPoints: null == bondPoints ? _self.bondPoints : bondPoints // ignore: cast_nullable_to_non_nullable
as int,wisdomPoints: null == wisdomPoints ? _self.wisdomPoints : wisdomPoints // ignore: cast_nullable_to_non_nullable
as int,spiritPoints: null == spiritPoints ? _self.spiritPoints : spiritPoints // ignore: cast_nullable_to_non_nullable
as int,lastFedAt: freezed == lastFedAt ? _self.lastFedAt : lastFedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastInteractedAt: freezed == lastInteractedAt ? _self.lastInteractedAt : lastInteractedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,unlockedAt: null == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
