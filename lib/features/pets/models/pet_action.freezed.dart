// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PetAction {

 Pet get pet; int get treats; bool get rewarded;@JsonKey(name: 'leveled_up') bool get leveledUp;
/// Create a copy of PetAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetActionCopyWith<PetAction> get copyWith => _$PetActionCopyWithImpl<PetAction>(this as PetAction, _$identity);

  /// Serializes this PetAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetAction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetAction&&(identical(other.pet, _this.pet) || other.pet == _this.pet)&&(identical(other.treats, _this.treats) || other.treats == _this.treats)&&(identical(other.rewarded, _this.rewarded) || other.rewarded == _this.rewarded)&&(identical(other.leveledUp, _this.leveledUp) || other.leveledUp == _this.leveledUp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetAction;
  return Object.hash(runtimeType,_this.pet,_this.treats,_this.rewarded,_this.leveledUp);
}

@override
String toString() {
  final _this = this as PetAction;
  return 'PetAction(pet: ${_this.pet}, treats: ${_this.treats}, rewarded: ${_this.rewarded}, leveledUp: ${_this.leveledUp})';
}


}

/// @nodoc
abstract mixin class $PetActionCopyWith<$Res>  {
  factory $PetActionCopyWith(PetAction value, $Res Function(PetAction) _then) = _$PetActionCopyWithImpl;
@useResult
$Res call({
 Pet pet, int treats, bool rewarded,@JsonKey(name: 'leveled_up') bool leveledUp
});


$PetCopyWith<$Res> get pet;

}
/// @nodoc
class _$PetActionCopyWithImpl<$Res>
    implements $PetActionCopyWith<$Res> {
  _$PetActionCopyWithImpl(this._self, this._then);

  final PetAction _self;
  final $Res Function(PetAction) _then;

/// Create a copy of PetAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pet = null,Object? treats = null,Object? rewarded = null,Object? leveledUp = null,}) {
  return _then(PetAction(
pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as Pet,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,rewarded: null == rewarded ? _self.rewarded : rewarded // ignore: cast_nullable_to_non_nullable
as bool,leveledUp: null == leveledUp ? _self.leveledUp : leveledUp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PetAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get pet {
  
  return $PetCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetAction].
extension PetActionPatterns on PetAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetAction value)  $default,){
final _that = this;
switch (_that) {
case _PetAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetAction value)?  $default,){
final _that = this;
switch (_that) {
case _PetAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Pet pet,  int treats,  bool rewarded, @JsonKey(name: 'leveled_up')  bool leveledUp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetAction() when $default != null:
return $default(_that.pet,_that.treats,_that.rewarded,_that.leveledUp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Pet pet,  int treats,  bool rewarded, @JsonKey(name: 'leveled_up')  bool leveledUp)  $default,) {final _that = this;
switch (_that) {
case _PetAction():
return $default(_that.pet,_that.treats,_that.rewarded,_that.leveledUp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Pet pet,  int treats,  bool rewarded, @JsonKey(name: 'leveled_up')  bool leveledUp)?  $default,) {final _that = this;
switch (_that) {
case _PetAction() when $default != null:
return $default(_that.pet,_that.treats,_that.rewarded,_that.leveledUp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetAction implements PetAction {
  const _PetAction({required this.pet, required this.treats, required this.rewarded, @JsonKey(name: 'leveled_up') required this.leveledUp});
  factory _PetAction.fromJson(Map<String, dynamic> json) => _$PetActionFromJson(json);

@override final  Pet pet;
@override final  int treats;
@override final  bool rewarded;
@override@JsonKey(name: 'leveled_up') final  bool leveledUp;

/// Create a copy of PetAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetActionCopyWith<_PetAction> get copyWith => __$PetActionCopyWithImpl<_PetAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetActionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetAction&&(identical(other.pet, pet) || other.pet == pet)&&(identical(other.treats, treats) || other.treats == treats)&&(identical(other.rewarded, rewarded) || other.rewarded == rewarded)&&(identical(other.leveledUp, leveledUp) || other.leveledUp == leveledUp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pet,treats,rewarded,leveledUp);
}

@override
String toString() {
    return 'PetAction(pet: $pet, treats: $treats, rewarded: $rewarded, leveledUp: $leveledUp)';
}


}

/// @nodoc
abstract mixin class _$PetActionCopyWith<$Res> implements $PetActionCopyWith<$Res> {
  factory _$PetActionCopyWith(_PetAction value, $Res Function(_PetAction) _then) = __$PetActionCopyWithImpl;
@override @useResult
$Res call({
 Pet pet, int treats, bool rewarded,@JsonKey(name: 'leveled_up') bool leveledUp
});


@override $PetCopyWith<$Res> get pet;

}
/// @nodoc
class __$PetActionCopyWithImpl<$Res>
    implements _$PetActionCopyWith<$Res> {
  __$PetActionCopyWithImpl(this._self, this._then);

  final _PetAction _self;
  final $Res Function(_PetAction) _then;

/// Create a copy of PetAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pet = null,Object? treats = null,Object? rewarded = null,Object? leveledUp = null,}) {
  return _then(_PetAction(
pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as Pet,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,rewarded: null == rewarded ? _self.rewarded : rewarded // ignore: cast_nullable_to_non_nullable
as bool,leveledUp: null == leveledUp ? _self.leveledUp : leveledUp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PetAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetCopyWith<$Res> get pet {
  
  return $PetCopyWith<$Res>(_self.pet, (value) {
    return _then(_self.copyWith(pet: value));
  });
}
}

// dart format on
