// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_mobile_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoogleMobileRequest {

@JsonKey(name: 'id_token') String get idToken;
/// Create a copy of GoogleMobileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleMobileRequestCopyWith<GoogleMobileRequest> get copyWith => _$GoogleMobileRequestCopyWithImpl<GoogleMobileRequest>(this as GoogleMobileRequest, _$identity);

  /// Serializes this GoogleMobileRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoogleMobileRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleMobileRequest&&(identical(other.idToken, _this.idToken) || other.idToken == _this.idToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoogleMobileRequest;
  return Object.hash(runtimeType,_this.idToken);
}

@override
String toString() {
  final _this = this as GoogleMobileRequest;
  return 'GoogleMobileRequest(idToken: ${_this.idToken})';
}


}

/// @nodoc
abstract mixin class $GoogleMobileRequestCopyWith<$Res>  {
  factory $GoogleMobileRequestCopyWith(GoogleMobileRequest value, $Res Function(GoogleMobileRequest) _then) = _$GoogleMobileRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_token') String idToken
});




}
/// @nodoc
class _$GoogleMobileRequestCopyWithImpl<$Res>
    implements $GoogleMobileRequestCopyWith<$Res> {
  _$GoogleMobileRequestCopyWithImpl(this._self, this._then);

  final GoogleMobileRequest _self;
  final $Res Function(GoogleMobileRequest) _then;

/// Create a copy of GoogleMobileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idToken = null,}) {
  return _then(GoogleMobileRequest(
idToken: null == idToken ? _self.idToken : idToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GoogleMobileRequest].
extension GoogleMobileRequestPatterns on GoogleMobileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleMobileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleMobileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleMobileRequest value)  $default,){
final _that = this;
switch (_that) {
case _GoogleMobileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleMobileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleMobileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_token')  String idToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleMobileRequest() when $default != null:
return $default(_that.idToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_token')  String idToken)  $default,) {final _that = this;
switch (_that) {
case _GoogleMobileRequest():
return $default(_that.idToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_token')  String idToken)?  $default,) {final _that = this;
switch (_that) {
case _GoogleMobileRequest() when $default != null:
return $default(_that.idToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoogleMobileRequest implements GoogleMobileRequest {
  const _GoogleMobileRequest({@JsonKey(name: 'id_token') required this.idToken});
  factory _GoogleMobileRequest.fromJson(Map<String, dynamic> json) => _$GoogleMobileRequestFromJson(json);

@override@JsonKey(name: 'id_token') final  String idToken;

/// Create a copy of GoogleMobileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleMobileRequestCopyWith<_GoogleMobileRequest> get copyWith => __$GoogleMobileRequestCopyWithImpl<_GoogleMobileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoogleMobileRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleMobileRequest&&(identical(other.idToken, idToken) || other.idToken == idToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,idToken);
}

@override
String toString() {
    return 'GoogleMobileRequest(idToken: $idToken)';
}


}

/// @nodoc
abstract mixin class _$GoogleMobileRequestCopyWith<$Res> implements $GoogleMobileRequestCopyWith<$Res> {
  factory _$GoogleMobileRequestCopyWith(_GoogleMobileRequest value, $Res Function(_GoogleMobileRequest) _then) = __$GoogleMobileRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_token') String idToken
});




}
/// @nodoc
class __$GoogleMobileRequestCopyWithImpl<$Res>
    implements _$GoogleMobileRequestCopyWith<$Res> {
  __$GoogleMobileRequestCopyWithImpl(this._self, this._then);

  final _GoogleMobileRequest _self;
  final $Res Function(_GoogleMobileRequest) _then;

/// Create a copy of GoogleMobileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idToken = null,}) {
  return _then(_GoogleMobileRequest(
idToken: null == idToken ? _self.idToken : idToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
