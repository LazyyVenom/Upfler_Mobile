// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_actor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationActor {

 String get username; String get name;@JsonKey(name: 'avatar_url') String? get avatarUrl;
/// Create a copy of NotificationActor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationActorCopyWith<NotificationActor> get copyWith => _$NotificationActorCopyWithImpl<NotificationActor>(this as NotificationActor, _$identity);

  /// Serializes this NotificationActor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationActor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationActor&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationActor;
  return Object.hash(runtimeType,_this.username,_this.name,_this.avatarUrl);
}

@override
String toString() {
  final _this = this as NotificationActor;
  return 'NotificationActor(username: ${_this.username}, name: ${_this.name}, avatarUrl: ${_this.avatarUrl})';
}


}

/// @nodoc
abstract mixin class $NotificationActorCopyWith<$Res>  {
  factory $NotificationActorCopyWith(NotificationActor value, $Res Function(NotificationActor) _then) = _$NotificationActorCopyWithImpl;
@useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl
});




}
/// @nodoc
class _$NotificationActorCopyWithImpl<$Res>
    implements $NotificationActorCopyWith<$Res> {
  _$NotificationActorCopyWithImpl(this._self, this._then);

  final NotificationActor _self;
  final $Res Function(NotificationActor) _then;

/// Create a copy of NotificationActor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,}) {
  return _then(NotificationActor(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationActor].
extension NotificationActorPatterns on NotificationActor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationActor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationActor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationActor value)  $default,){
final _that = this;
switch (_that) {
case _NotificationActor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationActor value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationActor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationActor() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _NotificationActor():
return $default(_that.username,_that.name,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String name, @JsonKey(name: 'avatar_url')  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _NotificationActor() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationActor implements NotificationActor {
  const _NotificationActor({required this.username, required this.name, @JsonKey(name: 'avatar_url') this.avatarUrl});
  factory _NotificationActor.fromJson(Map<String, dynamic> json) => _$NotificationActorFromJson(json);

@override final  String username;
@override final  String name;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;

/// Create a copy of NotificationActor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationActorCopyWith<_NotificationActor> get copyWith => __$NotificationActorCopyWithImpl<_NotificationActor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationActorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationActor&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,username,name,avatarUrl);
}

@override
String toString() {
    return 'NotificationActor(username: $username, name: $name, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$NotificationActorCopyWith<$Res> implements $NotificationActorCopyWith<$Res> {
  factory _$NotificationActorCopyWith(_NotificationActor value, $Res Function(_NotificationActor) _then) = __$NotificationActorCopyWithImpl;
@override @useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl
});




}
/// @nodoc
class __$NotificationActorCopyWithImpl<$Res>
    implements _$NotificationActorCopyWith<$Res> {
  __$NotificationActorCopyWithImpl(this._self, this._then);

  final _NotificationActor _self;
  final $Res Function(_NotificationActor) _then;

/// Create a copy of NotificationActor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,}) {
  return _then(_NotificationActor(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
