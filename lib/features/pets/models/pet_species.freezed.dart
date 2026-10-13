// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_species.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PetSpecies {

 String get id; String get name; String? get title; String? get description; String? get perk;@JsonKey(name: 'starter_available') bool get starterAvailable;@JsonKey(name: 'unlock_card_id') String? get unlockCardId;@JsonKey(name: 'is_unlocked') bool get isUnlocked;
/// Create a copy of PetSpecies
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetSpeciesCopyWith<PetSpecies> get copyWith => _$PetSpeciesCopyWithImpl<PetSpecies>(this as PetSpecies, _$identity);

  /// Serializes this PetSpecies to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetSpecies;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetSpecies&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.perk, _this.perk) || other.perk == _this.perk)&&(identical(other.starterAvailable, _this.starterAvailable) || other.starterAvailable == _this.starterAvailable)&&(identical(other.unlockCardId, _this.unlockCardId) || other.unlockCardId == _this.unlockCardId)&&(identical(other.isUnlocked, _this.isUnlocked) || other.isUnlocked == _this.isUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetSpecies;
  return Object.hash(runtimeType,_this.id,_this.name,_this.title,_this.description,_this.perk,_this.starterAvailable,_this.unlockCardId,_this.isUnlocked);
}

@override
String toString() {
  final _this = this as PetSpecies;
  return 'PetSpecies(id: ${_this.id}, name: ${_this.name}, title: ${_this.title}, description: ${_this.description}, perk: ${_this.perk}, starterAvailable: ${_this.starterAvailable}, unlockCardId: ${_this.unlockCardId}, isUnlocked: ${_this.isUnlocked})';
}


}

/// @nodoc
abstract mixin class $PetSpeciesCopyWith<$Res>  {
  factory $PetSpeciesCopyWith(PetSpecies value, $Res Function(PetSpecies) _then) = _$PetSpeciesCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? title, String? description, String? perk,@JsonKey(name: 'starter_available') bool starterAvailable,@JsonKey(name: 'unlock_card_id') String? unlockCardId,@JsonKey(name: 'is_unlocked') bool isUnlocked
});




}
/// @nodoc
class _$PetSpeciesCopyWithImpl<$Res>
    implements $PetSpeciesCopyWith<$Res> {
  _$PetSpeciesCopyWithImpl(this._self, this._then);

  final PetSpecies _self;
  final $Res Function(PetSpecies) _then;

/// Create a copy of PetSpecies
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? title = freezed,Object? description = freezed,Object? perk = freezed,Object? starterAvailable = null,Object? unlockCardId = freezed,Object? isUnlocked = null,}) {
  return _then(PetSpecies(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,perk: freezed == perk ? _self.perk : perk // ignore: cast_nullable_to_non_nullable
as String?,starterAvailable: null == starterAvailable ? _self.starterAvailable : starterAvailable // ignore: cast_nullable_to_non_nullable
as bool,unlockCardId: freezed == unlockCardId ? _self.unlockCardId : unlockCardId // ignore: cast_nullable_to_non_nullable
as String?,isUnlocked: null == isUnlocked ? _self.isUnlocked : isUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PetSpecies].
extension PetSpeciesPatterns on PetSpecies {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetSpecies value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetSpecies() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetSpecies value)  $default,){
final _that = this;
switch (_that) {
case _PetSpecies():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetSpecies value)?  $default,){
final _that = this;
switch (_that) {
case _PetSpecies() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? title,  String? description,  String? perk, @JsonKey(name: 'starter_available')  bool starterAvailable, @JsonKey(name: 'unlock_card_id')  String? unlockCardId, @JsonKey(name: 'is_unlocked')  bool isUnlocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetSpecies() when $default != null:
return $default(_that.id,_that.name,_that.title,_that.description,_that.perk,_that.starterAvailable,_that.unlockCardId,_that.isUnlocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? title,  String? description,  String? perk, @JsonKey(name: 'starter_available')  bool starterAvailable, @JsonKey(name: 'unlock_card_id')  String? unlockCardId, @JsonKey(name: 'is_unlocked')  bool isUnlocked)  $default,) {final _that = this;
switch (_that) {
case _PetSpecies():
return $default(_that.id,_that.name,_that.title,_that.description,_that.perk,_that.starterAvailable,_that.unlockCardId,_that.isUnlocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? title,  String? description,  String? perk, @JsonKey(name: 'starter_available')  bool starterAvailable, @JsonKey(name: 'unlock_card_id')  String? unlockCardId, @JsonKey(name: 'is_unlocked')  bool isUnlocked)?  $default,) {final _that = this;
switch (_that) {
case _PetSpecies() when $default != null:
return $default(_that.id,_that.name,_that.title,_that.description,_that.perk,_that.starterAvailable,_that.unlockCardId,_that.isUnlocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetSpecies implements PetSpecies {
  const _PetSpecies({required this.id, required this.name, this.title, this.description, this.perk, @JsonKey(name: 'starter_available') required this.starterAvailable, @JsonKey(name: 'unlock_card_id') this.unlockCardId, @JsonKey(name: 'is_unlocked') required this.isUnlocked});
  factory _PetSpecies.fromJson(Map<String, dynamic> json) => _$PetSpeciesFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? title;
@override final  String? description;
@override final  String? perk;
@override@JsonKey(name: 'starter_available') final  bool starterAvailable;
@override@JsonKey(name: 'unlock_card_id') final  String? unlockCardId;
@override@JsonKey(name: 'is_unlocked') final  bool isUnlocked;

/// Create a copy of PetSpecies
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetSpeciesCopyWith<_PetSpecies> get copyWith => __$PetSpeciesCopyWithImpl<_PetSpecies>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetSpeciesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetSpecies&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.perk, perk) || other.perk == perk)&&(identical(other.starterAvailable, starterAvailable) || other.starterAvailable == starterAvailable)&&(identical(other.unlockCardId, unlockCardId) || other.unlockCardId == unlockCardId)&&(identical(other.isUnlocked, isUnlocked) || other.isUnlocked == isUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,title,description,perk,starterAvailable,unlockCardId,isUnlocked);
}

@override
String toString() {
    return 'PetSpecies(id: $id, name: $name, title: $title, description: $description, perk: $perk, starterAvailable: $starterAvailable, unlockCardId: $unlockCardId, isUnlocked: $isUnlocked)';
}


}

/// @nodoc
abstract mixin class _$PetSpeciesCopyWith<$Res> implements $PetSpeciesCopyWith<$Res> {
  factory _$PetSpeciesCopyWith(_PetSpecies value, $Res Function(_PetSpecies) _then) = __$PetSpeciesCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? title, String? description, String? perk,@JsonKey(name: 'starter_available') bool starterAvailable,@JsonKey(name: 'unlock_card_id') String? unlockCardId,@JsonKey(name: 'is_unlocked') bool isUnlocked
});




}
/// @nodoc
class __$PetSpeciesCopyWithImpl<$Res>
    implements _$PetSpeciesCopyWith<$Res> {
  __$PetSpeciesCopyWithImpl(this._self, this._then);

  final _PetSpecies _self;
  final $Res Function(_PetSpecies) _then;

/// Create a copy of PetSpecies
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? title = freezed,Object? description = freezed,Object? perk = freezed,Object? starterAvailable = null,Object? unlockCardId = freezed,Object? isUnlocked = null,}) {
  return _then(_PetSpecies(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,perk: freezed == perk ? _self.perk : perk // ignore: cast_nullable_to_non_nullable
as String?,starterAvailable: null == starterAvailable ? _self.starterAvailable : starterAvailable // ignore: cast_nullable_to_non_nullable
as bool,unlockCardId: freezed == unlockCardId ? _self.unlockCardId : unlockCardId // ignore: cast_nullable_to_non_nullable
as String?,isUnlocked: null == isUnlocked ? _self.isUnlocked : isUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
