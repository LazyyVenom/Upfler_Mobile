// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reactions_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReactionsSummary {

 int get fire; int get clap; int get rocket; int get inspired;
/// Create a copy of ReactionsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReactionsSummaryCopyWith<ReactionsSummary> get copyWith => _$ReactionsSummaryCopyWithImpl<ReactionsSummary>(this as ReactionsSummary, _$identity);

  /// Serializes this ReactionsSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReactionsSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReactionsSummary&&(identical(other.fire, _this.fire) || other.fire == _this.fire)&&(identical(other.clap, _this.clap) || other.clap == _this.clap)&&(identical(other.rocket, _this.rocket) || other.rocket == _this.rocket)&&(identical(other.inspired, _this.inspired) || other.inspired == _this.inspired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReactionsSummary;
  return Object.hash(runtimeType,_this.fire,_this.clap,_this.rocket,_this.inspired);
}

@override
String toString() {
  final _this = this as ReactionsSummary;
  return 'ReactionsSummary(fire: ${_this.fire}, clap: ${_this.clap}, rocket: ${_this.rocket}, inspired: ${_this.inspired})';
}


}

/// @nodoc
abstract mixin class $ReactionsSummaryCopyWith<$Res>  {
  factory $ReactionsSummaryCopyWith(ReactionsSummary value, $Res Function(ReactionsSummary) _then) = _$ReactionsSummaryCopyWithImpl;
@useResult
$Res call({
 int fire, int clap, int rocket, int inspired
});




}
/// @nodoc
class _$ReactionsSummaryCopyWithImpl<$Res>
    implements $ReactionsSummaryCopyWith<$Res> {
  _$ReactionsSummaryCopyWithImpl(this._self, this._then);

  final ReactionsSummary _self;
  final $Res Function(ReactionsSummary) _then;

/// Create a copy of ReactionsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fire = null,Object? clap = null,Object? rocket = null,Object? inspired = null,}) {
  return _then(ReactionsSummary(
fire: null == fire ? _self.fire : fire // ignore: cast_nullable_to_non_nullable
as int,clap: null == clap ? _self.clap : clap // ignore: cast_nullable_to_non_nullable
as int,rocket: null == rocket ? _self.rocket : rocket // ignore: cast_nullable_to_non_nullable
as int,inspired: null == inspired ? _self.inspired : inspired // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReactionsSummary].
extension ReactionsSummaryPatterns on ReactionsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReactionsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReactionsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReactionsSummary value)  $default,){
final _that = this;
switch (_that) {
case _ReactionsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReactionsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ReactionsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int fire,  int clap,  int rocket,  int inspired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReactionsSummary() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int fire,  int clap,  int rocket,  int inspired)  $default,) {final _that = this;
switch (_that) {
case _ReactionsSummary():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int fire,  int clap,  int rocket,  int inspired)?  $default,) {final _that = this;
switch (_that) {
case _ReactionsSummary() when $default != null:
return $default(_that.fire,_that.clap,_that.rocket,_that.inspired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReactionsSummary implements ReactionsSummary {
  const _ReactionsSummary({this.fire = 0, this.clap = 0, this.rocket = 0, this.inspired = 0});
  factory _ReactionsSummary.fromJson(Map<String, dynamic> json) => _$ReactionsSummaryFromJson(json);

@override@JsonKey() final  int fire;
@override@JsonKey() final  int clap;
@override@JsonKey() final  int rocket;
@override@JsonKey() final  int inspired;

/// Create a copy of ReactionsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReactionsSummaryCopyWith<_ReactionsSummary> get copyWith => __$ReactionsSummaryCopyWithImpl<_ReactionsSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReactionsSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReactionsSummary&&(identical(other.fire, fire) || other.fire == fire)&&(identical(other.clap, clap) || other.clap == clap)&&(identical(other.rocket, rocket) || other.rocket == rocket)&&(identical(other.inspired, inspired) || other.inspired == inspired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fire,clap,rocket,inspired);
}

@override
String toString() {
    return 'ReactionsSummary(fire: $fire, clap: $clap, rocket: $rocket, inspired: $inspired)';
}


}

/// @nodoc
abstract mixin class _$ReactionsSummaryCopyWith<$Res> implements $ReactionsSummaryCopyWith<$Res> {
  factory _$ReactionsSummaryCopyWith(_ReactionsSummary value, $Res Function(_ReactionsSummary) _then) = __$ReactionsSummaryCopyWithImpl;
@override @useResult
$Res call({
 int fire, int clap, int rocket, int inspired
});




}
/// @nodoc
class __$ReactionsSummaryCopyWithImpl<$Res>
    implements _$ReactionsSummaryCopyWith<$Res> {
  __$ReactionsSummaryCopyWithImpl(this._self, this._then);

  final _ReactionsSummary _self;
  final $Res Function(_ReactionsSummary) _then;

/// Create a copy of ReactionsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fire = null,Object? clap = null,Object? rocket = null,Object? inspired = null,}) {
  return _then(_ReactionsSummary(
fire: null == fire ? _self.fire : fire // ignore: cast_nullable_to_non_nullable
as int,clap: null == clap ? _self.clap : clap // ignore: cast_nullable_to_non_nullable
as int,rocket: null == rocket ? _self.rocket : rocket // ignore: cast_nullable_to_non_nullable
as int,inspired: null == inspired ? _self.inspired : inspired // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
