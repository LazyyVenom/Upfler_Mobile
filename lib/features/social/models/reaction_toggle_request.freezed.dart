// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reaction_toggle_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReactionToggleRequest {

@JsonKey(name: 'reaction_type') ReactionType get reactionType;
/// Create a copy of ReactionToggleRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReactionToggleRequestCopyWith<ReactionToggleRequest> get copyWith => _$ReactionToggleRequestCopyWithImpl<ReactionToggleRequest>(this as ReactionToggleRequest, _$identity);

  /// Serializes this ReactionToggleRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReactionToggleRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReactionToggleRequest&&(identical(other.reactionType, _this.reactionType) || other.reactionType == _this.reactionType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReactionToggleRequest;
  return Object.hash(runtimeType,_this.reactionType);
}

@override
String toString() {
  final _this = this as ReactionToggleRequest;
  return 'ReactionToggleRequest(reactionType: ${_this.reactionType})';
}


}

/// @nodoc
abstract mixin class $ReactionToggleRequestCopyWith<$Res>  {
  factory $ReactionToggleRequestCopyWith(ReactionToggleRequest value, $Res Function(ReactionToggleRequest) _then) = _$ReactionToggleRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reaction_type') ReactionType reactionType
});




}
/// @nodoc
class _$ReactionToggleRequestCopyWithImpl<$Res>
    implements $ReactionToggleRequestCopyWith<$Res> {
  _$ReactionToggleRequestCopyWithImpl(this._self, this._then);

  final ReactionToggleRequest _self;
  final $Res Function(ReactionToggleRequest) _then;

/// Create a copy of ReactionToggleRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reactionType = null,}) {
  return _then(ReactionToggleRequest(
reactionType: null == reactionType ? _self.reactionType : reactionType // ignore: cast_nullable_to_non_nullable
as ReactionType,
  ));
}

}


/// Adds pattern-matching-related methods to [ReactionToggleRequest].
extension ReactionToggleRequestPatterns on ReactionToggleRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReactionToggleRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReactionToggleRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReactionToggleRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReactionToggleRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReactionToggleRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReactionToggleRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reaction_type')  ReactionType reactionType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReactionToggleRequest() when $default != null:
return $default(_that.reactionType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reaction_type')  ReactionType reactionType)  $default,) {final _that = this;
switch (_that) {
case _ReactionToggleRequest():
return $default(_that.reactionType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reaction_type')  ReactionType reactionType)?  $default,) {final _that = this;
switch (_that) {
case _ReactionToggleRequest() when $default != null:
return $default(_that.reactionType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReactionToggleRequest implements ReactionToggleRequest {
  const _ReactionToggleRequest({@JsonKey(name: 'reaction_type') required this.reactionType});
  factory _ReactionToggleRequest.fromJson(Map<String, dynamic> json) => _$ReactionToggleRequestFromJson(json);

@override@JsonKey(name: 'reaction_type') final  ReactionType reactionType;

/// Create a copy of ReactionToggleRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReactionToggleRequestCopyWith<_ReactionToggleRequest> get copyWith => __$ReactionToggleRequestCopyWithImpl<_ReactionToggleRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReactionToggleRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReactionToggleRequest&&(identical(other.reactionType, reactionType) || other.reactionType == reactionType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reactionType);
}

@override
String toString() {
    return 'ReactionToggleRequest(reactionType: $reactionType)';
}


}

/// @nodoc
abstract mixin class _$ReactionToggleRequestCopyWith<$Res> implements $ReactionToggleRequestCopyWith<$Res> {
  factory _$ReactionToggleRequestCopyWith(_ReactionToggleRequest value, $Res Function(_ReactionToggleRequest) _then) = __$ReactionToggleRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reaction_type') ReactionType reactionType
});




}
/// @nodoc
class __$ReactionToggleRequestCopyWithImpl<$Res>
    implements _$ReactionToggleRequestCopyWith<$Res> {
  __$ReactionToggleRequestCopyWithImpl(this._self, this._then);

  final _ReactionToggleRequest _self;
  final $Res Function(_ReactionToggleRequest) _then;

/// Create a copy of ReactionToggleRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reactionType = null,}) {
  return _then(_ReactionToggleRequest(
reactionType: null == reactionType ? _self.reactionType : reactionType // ignore: cast_nullable_to_non_nullable
as ReactionType,
  ));
}


}

// dart format on
