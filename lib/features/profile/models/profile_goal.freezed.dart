// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileGoal {

 String get id; String get title;
/// Create a copy of ProfileGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileGoalCopyWith<ProfileGoal> get copyWith => _$ProfileGoalCopyWithImpl<ProfileGoal>(this as ProfileGoal, _$identity);

  /// Serializes this ProfileGoal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileGoal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileGoal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileGoal;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as ProfileGoal;
  return 'ProfileGoal(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $ProfileGoalCopyWith<$Res>  {
  factory $ProfileGoalCopyWith(ProfileGoal value, $Res Function(ProfileGoal) _then) = _$ProfileGoalCopyWithImpl;
@useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class _$ProfileGoalCopyWithImpl<$Res>
    implements $ProfileGoalCopyWith<$Res> {
  _$ProfileGoalCopyWithImpl(this._self, this._then);

  final ProfileGoal _self;
  final $Res Function(ProfileGoal) _then;

/// Create a copy of ProfileGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(ProfileGoal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileGoal].
extension ProfileGoalPatterns on ProfileGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileGoal value)  $default,){
final _that = this;
switch (_that) {
case _ProfileGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileGoal value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileGoal() when $default != null:
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title)  $default,) {final _that = this;
switch (_that) {
case _ProfileGoal():
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title)?  $default,) {final _that = this;
switch (_that) {
case _ProfileGoal() when $default != null:
return $default(_that.id,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileGoal implements ProfileGoal {
  const _ProfileGoal({required this.id, required this.title});
  factory _ProfileGoal.fromJson(Map<String, dynamic> json) => _$ProfileGoalFromJson(json);

@override final  String id;
@override final  String title;

/// Create a copy of ProfileGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileGoalCopyWith<_ProfileGoal> get copyWith => __$ProfileGoalCopyWithImpl<_ProfileGoal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileGoalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileGoal&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'ProfileGoal(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$ProfileGoalCopyWith<$Res> implements $ProfileGoalCopyWith<$Res> {
  factory _$ProfileGoalCopyWith(_ProfileGoal value, $Res Function(_ProfileGoal) _then) = __$ProfileGoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class __$ProfileGoalCopyWithImpl<$Res>
    implements _$ProfileGoalCopyWith<$Res> {
  __$ProfileGoalCopyWithImpl(this._self, this._then);

  final _ProfileGoal _self;
  final $Res Function(_ProfileGoal) _then;

/// Create a copy of ProfileGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_ProfileGoal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
