// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_reactions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserReactions {

 bool get fire; bool get clap; bool get rocket; bool get inspired;
/// Create a copy of UserReactions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserReactionsCopyWith<UserReactions> get copyWith => _$UserReactionsCopyWithImpl<UserReactions>(this as UserReactions, _$identity);

  /// Serializes this UserReactions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserReactions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserReactions&&(identical(other.fire, _this.fire) || other.fire == _this.fire)&&(identical(other.clap, _this.clap) || other.clap == _this.clap)&&(identical(other.rocket, _this.rocket) || other.rocket == _this.rocket)&&(identical(other.inspired, _this.inspired) || other.inspired == _this.inspired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserReactions;
  return Object.hash(runtimeType,_this.fire,_this.clap,_this.rocket,_this.inspired);
}

@override
String toString() {
  final _this = this as UserReactions;
  return 'UserReactions(fire: ${_this.fire}, clap: ${_this.clap}, rocket: ${_this.rocket}, inspired: ${_this.inspired})';
}


}

/// @nodoc
abstract mixin class $UserReactionsCopyWith<$Res>  {
  factory $UserReactionsCopyWith(UserReactions value, $Res Function(UserReactions) _then) = _$UserReactionsCopyWithImpl;
@useResult
$Res call({
 bool fire, bool clap, bool rocket, bool inspired
});




}
/// @nodoc
class _$UserReactionsCopyWithImpl<$Res>
    implements $UserReactionsCopyWith<$Res> {
  _$UserReactionsCopyWithImpl(this._self, this._then);

  final UserReactions _self;
  final $Res Function(UserReactions) _then;

/// Create a copy of UserReactions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fire = null,Object? clap = null,Object? rocket = null,Object? inspired = null,}) {
  return _then(UserReactions(
fire: null == fire ? _self.fire : fire // ignore: cast_nullable_to_non_nullable
as bool,clap: null == clap ? _self.clap : clap // ignore: cast_nullable_to_non_nullable
as bool,rocket: null == rocket ? _self.rocket : rocket // ignore: cast_nullable_to_non_nullable
as bool,inspired: null == inspired ? _self.inspired : inspired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserReactions].
extension UserReactionsPatterns on UserReactions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserReactions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserReactions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserReactions value)  $default,){
final _that = this;
switch (_that) {
case _UserReactions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserReactions value)?  $default,){
final _that = this;
switch (_that) {
case _UserReactions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool fire,  bool clap,  bool rocket,  bool inspired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserReactions() when $default != null:
return $default(_that.fire,_that.clap,_that.rocket,_that.inspired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool fire,  bool clap,  bool rocket,  bool inspired)  $default,) {final _that = this;
switch (_that) {
case _UserReactions():
return $default(_that.fire,_that.clap,_that.rocket,_that.inspired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool fire,  bool clap,  bool rocket,  bool inspired)?  $default,) {final _that = this;
switch (_that) {
case _UserReactions() when $default != null:
return $default(_that.fire,_that.clap,_that.rocket,_that.inspired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserReactions implements UserReactions {
  const _UserReactions({this.fire = false, this.clap = false, this.rocket = false, this.inspired = false});
  factory _UserReactions.fromJson(Map<String, dynamic> json) => _$UserReactionsFromJson(json);

@override@JsonKey() final  bool fire;
@override@JsonKey() final  bool clap;
@override@JsonKey() final  bool rocket;
@override@JsonKey() final  bool inspired;

/// Create a copy of UserReactions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserReactionsCopyWith<_UserReactions> get copyWith => __$UserReactionsCopyWithImpl<_UserReactions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserReactionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserReactions&&(identical(other.fire, fire) || other.fire == fire)&&(identical(other.clap, clap) || other.clap == clap)&&(identical(other.rocket, rocket) || other.rocket == rocket)&&(identical(other.inspired, inspired) || other.inspired == inspired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fire,clap,rocket,inspired);
}

@override
String toString() {
    return 'UserReactions(fire: $fire, clap: $clap, rocket: $rocket, inspired: $inspired)';
}


}

/// @nodoc
abstract mixin class _$UserReactionsCopyWith<$Res> implements $UserReactionsCopyWith<$Res> {
  factory _$UserReactionsCopyWith(_UserReactions value, $Res Function(_UserReactions) _then) = __$UserReactionsCopyWithImpl;
@override @useResult
$Res call({
 bool fire, bool clap, bool rocket, bool inspired
});




}
/// @nodoc
class __$UserReactionsCopyWithImpl<$Res>
    implements _$UserReactionsCopyWith<$Res> {
  __$UserReactionsCopyWithImpl(this._self, this._then);

  final _UserReactions _self;
  final $Res Function(_UserReactions) _then;

/// Create a copy of UserReactions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fire = null,Object? clap = null,Object? rocket = null,Object? inspired = null,}) {
  return _then(_UserReactions(
fire: null == fire ? _self.fire : fire // ignore: cast_nullable_to_non_nullable
as bool,clap: null == clap ? _self.clap : clap // ignore: cast_nullable_to_non_nullable
as bool,rocket: null == rocket ? _self.rocket : rocket // ignore: cast_nullable_to_non_nullable
as bool,inspired: null == inspired ? _self.inspired : inspired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
