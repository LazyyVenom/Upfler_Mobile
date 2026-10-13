// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmark_author.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookmarkAuthor {

 String get username; String get name;@JsonKey(name: 'avatar_url') String? get avatarUrl;
/// Create a copy of BookmarkAuthor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkAuthorCopyWith<BookmarkAuthor> get copyWith => _$BookmarkAuthorCopyWithImpl<BookmarkAuthor>(this as BookmarkAuthor, _$identity);

  /// Serializes this BookmarkAuthor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookmarkAuthor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkAuthor&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookmarkAuthor;
  return Object.hash(runtimeType,_this.username,_this.name,_this.avatarUrl);
}

@override
String toString() {
  final _this = this as BookmarkAuthor;
  return 'BookmarkAuthor(username: ${_this.username}, name: ${_this.name}, avatarUrl: ${_this.avatarUrl})';
}


}

/// @nodoc
abstract mixin class $BookmarkAuthorCopyWith<$Res>  {
  factory $BookmarkAuthorCopyWith(BookmarkAuthor value, $Res Function(BookmarkAuthor) _then) = _$BookmarkAuthorCopyWithImpl;
@useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl
});




}
/// @nodoc
class _$BookmarkAuthorCopyWithImpl<$Res>
    implements $BookmarkAuthorCopyWith<$Res> {
  _$BookmarkAuthorCopyWithImpl(this._self, this._then);

  final BookmarkAuthor _self;
  final $Res Function(BookmarkAuthor) _then;

/// Create a copy of BookmarkAuthor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,}) {
  return _then(BookmarkAuthor(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookmarkAuthor].
extension BookmarkAuthorPatterns on BookmarkAuthor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarkAuthor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarkAuthor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarkAuthor value)  $default,){
final _that = this;
switch (_that) {
case _BookmarkAuthor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarkAuthor value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarkAuthor() when $default != null:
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
case _BookmarkAuthor() when $default != null:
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
case _BookmarkAuthor():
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
case _BookmarkAuthor() when $default != null:
return $default(_that.username,_that.name,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookmarkAuthor implements BookmarkAuthor {
  const _BookmarkAuthor({required this.username, required this.name, @JsonKey(name: 'avatar_url') this.avatarUrl});
  factory _BookmarkAuthor.fromJson(Map<String, dynamic> json) => _$BookmarkAuthorFromJson(json);

@override final  String username;
@override final  String name;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;

/// Create a copy of BookmarkAuthor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarkAuthorCopyWith<_BookmarkAuthor> get copyWith => __$BookmarkAuthorCopyWithImpl<_BookmarkAuthor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookmarkAuthorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarkAuthor&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,username,name,avatarUrl);
}

@override
String toString() {
    return 'BookmarkAuthor(username: $username, name: $name, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$BookmarkAuthorCopyWith<$Res> implements $BookmarkAuthorCopyWith<$Res> {
  factory _$BookmarkAuthorCopyWith(_BookmarkAuthor value, $Res Function(_BookmarkAuthor) _then) = __$BookmarkAuthorCopyWithImpl;
@override @useResult
$Res call({
 String username, String name,@JsonKey(name: 'avatar_url') String? avatarUrl
});




}
/// @nodoc
class __$BookmarkAuthorCopyWithImpl<$Res>
    implements _$BookmarkAuthorCopyWith<$Res> {
  __$BookmarkAuthorCopyWithImpl(this._self, this._then);

  final _BookmarkAuthor _self;
  final $Res Function(_BookmarkAuthor) _then;

/// Create a copy of BookmarkAuthor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? name = null,Object? avatarUrl = freezed,}) {
  return _then(_BookmarkAuthor(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
