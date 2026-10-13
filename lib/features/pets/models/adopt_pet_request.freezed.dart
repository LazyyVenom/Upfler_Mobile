// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adopt_pet_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdoptPetRequest {

@JsonKey(name: 'species_id') String get speciesId;@JsonKey(includeIfNull: false) String? get nickname; AdoptMethod get method;
/// Create a copy of AdoptPetRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdoptPetRequestCopyWith<AdoptPetRequest> get copyWith => _$AdoptPetRequestCopyWithImpl<AdoptPetRequest>(this as AdoptPetRequest, _$identity);

  /// Serializes this AdoptPetRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdoptPetRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdoptPetRequest&&(identical(other.speciesId, _this.speciesId) || other.speciesId == _this.speciesId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.method, _this.method) || other.method == _this.method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdoptPetRequest;
  return Object.hash(runtimeType,_this.speciesId,_this.nickname,_this.method);
}

@override
String toString() {
  final _this = this as AdoptPetRequest;
  return 'AdoptPetRequest(speciesId: ${_this.speciesId}, nickname: ${_this.nickname}, method: ${_this.method})';
}


}

/// @nodoc
abstract mixin class $AdoptPetRequestCopyWith<$Res>  {
  factory $AdoptPetRequestCopyWith(AdoptPetRequest value, $Res Function(AdoptPetRequest) _then) = _$AdoptPetRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'species_id') String speciesId,@JsonKey(includeIfNull: false) String? nickname, AdoptMethod method
});




}
/// @nodoc
class _$AdoptPetRequestCopyWithImpl<$Res>
    implements $AdoptPetRequestCopyWith<$Res> {
  _$AdoptPetRequestCopyWithImpl(this._self, this._then);

  final AdoptPetRequest _self;
  final $Res Function(AdoptPetRequest) _then;

/// Create a copy of AdoptPetRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speciesId = null,Object? nickname = freezed,Object? method = null,}) {
  return _then(AdoptPetRequest(
speciesId: null == speciesId ? _self.speciesId : speciesId // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as AdoptMethod,
  ));
}

}


/// Adds pattern-matching-related methods to [AdoptPetRequest].
extension AdoptPetRequestPatterns on AdoptPetRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdoptPetRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdoptPetRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdoptPetRequest value)  $default,){
final _that = this;
switch (_that) {
case _AdoptPetRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdoptPetRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AdoptPetRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'species_id')  String speciesId, @JsonKey(includeIfNull: false)  String? nickname,  AdoptMethod method)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdoptPetRequest() when $default != null:
return $default(_that.speciesId,_that.nickname,_that.method);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'species_id')  String speciesId, @JsonKey(includeIfNull: false)  String? nickname,  AdoptMethod method)  $default,) {final _that = this;
switch (_that) {
case _AdoptPetRequest():
return $default(_that.speciesId,_that.nickname,_that.method);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'species_id')  String speciesId, @JsonKey(includeIfNull: false)  String? nickname,  AdoptMethod method)?  $default,) {final _that = this;
switch (_that) {
case _AdoptPetRequest() when $default != null:
return $default(_that.speciesId,_that.nickname,_that.method);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdoptPetRequest implements AdoptPetRequest {
  const _AdoptPetRequest({@JsonKey(name: 'species_id') required this.speciesId, @JsonKey(includeIfNull: false) this.nickname, required this.method});
  factory _AdoptPetRequest.fromJson(Map<String, dynamic> json) => _$AdoptPetRequestFromJson(json);

@override@JsonKey(name: 'species_id') final  String speciesId;
@override@JsonKey(includeIfNull: false) final  String? nickname;
@override final  AdoptMethod method;

/// Create a copy of AdoptPetRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdoptPetRequestCopyWith<_AdoptPetRequest> get copyWith => __$AdoptPetRequestCopyWithImpl<_AdoptPetRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdoptPetRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdoptPetRequest&&(identical(other.speciesId, speciesId) || other.speciesId == speciesId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.method, method) || other.method == method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,speciesId,nickname,method);
}

@override
String toString() {
    return 'AdoptPetRequest(speciesId: $speciesId, nickname: $nickname, method: $method)';
}


}

/// @nodoc
abstract mixin class _$AdoptPetRequestCopyWith<$Res> implements $AdoptPetRequestCopyWith<$Res> {
  factory _$AdoptPetRequestCopyWith(_AdoptPetRequest value, $Res Function(_AdoptPetRequest) _then) = __$AdoptPetRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'species_id') String speciesId,@JsonKey(includeIfNull: false) String? nickname, AdoptMethod method
});




}
/// @nodoc
class __$AdoptPetRequestCopyWithImpl<$Res>
    implements _$AdoptPetRequestCopyWith<$Res> {
  __$AdoptPetRequestCopyWithImpl(this._self, this._then);

  final _AdoptPetRequest _self;
  final $Res Function(_AdoptPetRequest) _then;

/// Create a copy of AdoptPetRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speciesId = null,Object? nickname = freezed,Object? method = null,}) {
  return _then(_AdoptPetRequest(
speciesId: null == speciesId ? _self.speciesId : speciesId // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as AdoptMethod,
  ));
}


}

// dart format on
