// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rename_pet_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RenamePetRequest {

 String get nickname;
/// Create a copy of RenamePetRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RenamePetRequestCopyWith<RenamePetRequest> get copyWith => _$RenamePetRequestCopyWithImpl<RenamePetRequest>(this as RenamePetRequest, _$identity);

  /// Serializes this RenamePetRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RenamePetRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RenamePetRequest&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RenamePetRequest;
  return Object.hash(runtimeType,_this.nickname);
}

@override
String toString() {
  final _this = this as RenamePetRequest;
  return 'RenamePetRequest(nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $RenamePetRequestCopyWith<$Res>  {
  factory $RenamePetRequestCopyWith(RenamePetRequest value, $Res Function(RenamePetRequest) _then) = _$RenamePetRequestCopyWithImpl;
@useResult
$Res call({
 String nickname
});




}
/// @nodoc
class _$RenamePetRequestCopyWithImpl<$Res>
    implements $RenamePetRequestCopyWith<$Res> {
  _$RenamePetRequestCopyWithImpl(this._self, this._then);

  final RenamePetRequest _self;
  final $Res Function(RenamePetRequest) _then;

/// Create a copy of RenamePetRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,}) {
  return _then(RenamePetRequest(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RenamePetRequest].
extension RenamePetRequestPatterns on RenamePetRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RenamePetRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RenamePetRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RenamePetRequest value)  $default,){
final _that = this;
switch (_that) {
case _RenamePetRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RenamePetRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RenamePetRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RenamePetRequest() when $default != null:
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname)  $default,) {final _that = this;
switch (_that) {
case _RenamePetRequest():
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname)?  $default,) {final _that = this;
switch (_that) {
case _RenamePetRequest() when $default != null:
return $default(_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RenamePetRequest implements RenamePetRequest {
  const _RenamePetRequest({required this.nickname});
  factory _RenamePetRequest.fromJson(Map<String, dynamic> json) => _$RenamePetRequestFromJson(json);

@override final  String nickname;

/// Create a copy of RenamePetRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RenamePetRequestCopyWith<_RenamePetRequest> get copyWith => __$RenamePetRequestCopyWithImpl<_RenamePetRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RenamePetRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RenamePetRequest&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nickname);
}

@override
String toString() {
    return 'RenamePetRequest(nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$RenamePetRequestCopyWith<$Res> implements $RenamePetRequestCopyWith<$Res> {
  factory _$RenamePetRequestCopyWith(_RenamePetRequest value, $Res Function(_RenamePetRequest) _then) = __$RenamePetRequestCopyWithImpl;
@override @useResult
$Res call({
 String nickname
});




}
/// @nodoc
class __$RenamePetRequestCopyWithImpl<$Res>
    implements _$RenamePetRequestCopyWith<$Res> {
  __$RenamePetRequestCopyWithImpl(this._self, this._then);

  final _RenamePetRequest _self;
  final $Res Function(_RenamePetRequest) _then;

/// Create a copy of RenamePetRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,}) {
  return _then(_RenamePetRequest(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
