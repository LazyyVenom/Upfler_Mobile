// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pets_me.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PetsMe {

 List<Pet> get pets; int get treats;@JsonKey(name: 'visited_today') bool get visitedToday; Quote? get quote;
/// Create a copy of PetsMe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetsMeCopyWith<PetsMe> get copyWith => _$PetsMeCopyWithImpl<PetsMe>(this as PetsMe, _$identity);

  /// Serializes this PetsMe to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetsMe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetsMe&&const DeepCollectionEquality().equals(other.pets, _this.pets)&&(identical(other.treats, _this.treats) || other.treats == _this.treats)&&(identical(other.visitedToday, _this.visitedToday) || other.visitedToday == _this.visitedToday)&&(identical(other.quote, _this.quote) || other.quote == _this.quote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetsMe;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pets),_this.treats,_this.visitedToday,_this.quote);
}

@override
String toString() {
  final _this = this as PetsMe;
  return 'PetsMe(pets: ${_this.pets}, treats: ${_this.treats}, visitedToday: ${_this.visitedToday}, quote: ${_this.quote})';
}


}

/// @nodoc
abstract mixin class $PetsMeCopyWith<$Res>  {
  factory $PetsMeCopyWith(PetsMe value, $Res Function(PetsMe) _then) = _$PetsMeCopyWithImpl;
@useResult
$Res call({
 List<Pet> pets, int treats,@JsonKey(name: 'visited_today') bool visitedToday, Quote? quote
});


$QuoteCopyWith<$Res>? get quote;

}
/// @nodoc
class _$PetsMeCopyWithImpl<$Res>
    implements $PetsMeCopyWith<$Res> {
  _$PetsMeCopyWithImpl(this._self, this._then);

  final PetsMe _self;
  final $Res Function(PetsMe) _then;

/// Create a copy of PetsMe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pets = null,Object? treats = null,Object? visitedToday = null,Object? quote = freezed,}) {
  return _then(PetsMe(
pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as List<Pet>,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,visitedToday: null == visitedToday ? _self.visitedToday : visitedToday // ignore: cast_nullable_to_non_nullable
as bool,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote?,
  ));
}
/// Create a copy of PetsMe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuoteCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $QuoteCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetsMe].
extension PetsMePatterns on PetsMe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetsMe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetsMe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetsMe value)  $default,){
final _that = this;
switch (_that) {
case _PetsMe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetsMe value)?  $default,){
final _that = this;
switch (_that) {
case _PetsMe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Pet> pets,  int treats, @JsonKey(name: 'visited_today')  bool visitedToday,  Quote? quote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetsMe() when $default != null:
return $default(_that.pets,_that.treats,_that.visitedToday,_that.quote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Pet> pets,  int treats, @JsonKey(name: 'visited_today')  bool visitedToday,  Quote? quote)  $default,) {final _that = this;
switch (_that) {
case _PetsMe():
return $default(_that.pets,_that.treats,_that.visitedToday,_that.quote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Pet> pets,  int treats, @JsonKey(name: 'visited_today')  bool visitedToday,  Quote? quote)?  $default,) {final _that = this;
switch (_that) {
case _PetsMe() when $default != null:
return $default(_that.pets,_that.treats,_that.visitedToday,_that.quote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetsMe implements PetsMe {
  const _PetsMe({required  List<Pet> pets, required this.treats, @JsonKey(name: 'visited_today') required this.visitedToday, this.quote}): _pets = pets;
  factory _PetsMe.fromJson(Map<String, dynamic> json) => _$PetsMeFromJson(json);

 final  List<Pet> _pets;
@override List<Pet> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}

@override final  int treats;
@override@JsonKey(name: 'visited_today') final  bool visitedToday;
@override final  Quote? quote;

/// Create a copy of PetsMe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetsMeCopyWith<_PetsMe> get copyWith => __$PetsMeCopyWithImpl<_PetsMe>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetsMeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetsMe&&const DeepCollectionEquality().equals(other.pets, _pets)&&(identical(other.treats, treats) || other.treats == treats)&&(identical(other.visitedToday, visitedToday) || other.visitedToday == visitedToday)&&(identical(other.quote, quote) || other.quote == quote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pets),treats,visitedToday,quote);
}

@override
String toString() {
    return 'PetsMe(pets: $pets, treats: $treats, visitedToday: $visitedToday, quote: $quote)';
}


}

/// @nodoc
abstract mixin class _$PetsMeCopyWith<$Res> implements $PetsMeCopyWith<$Res> {
  factory _$PetsMeCopyWith(_PetsMe value, $Res Function(_PetsMe) _then) = __$PetsMeCopyWithImpl;
@override @useResult
$Res call({
 List<Pet> pets, int treats,@JsonKey(name: 'visited_today') bool visitedToday, Quote? quote
});


@override $QuoteCopyWith<$Res>? get quote;

}
/// @nodoc
class __$PetsMeCopyWithImpl<$Res>
    implements _$PetsMeCopyWith<$Res> {
  __$PetsMeCopyWithImpl(this._self, this._then);

  final _PetsMe _self;
  final $Res Function(_PetsMe) _then;

/// Create a copy of PetsMe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pets = null,Object? treats = null,Object? visitedToday = null,Object? quote = freezed,}) {
  return _then(_PetsMe(
pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<Pet>,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,visitedToday: null == visitedToday ? _self.visitedToday : visitedToday // ignore: cast_nullable_to_non_nullable
as bool,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote?,
  ));
}

/// Create a copy of PetsMe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuoteCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $QuoteCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

// dart format on
