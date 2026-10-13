// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'xp_history_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$XpHistoryPoint {

 String get date; int get xp;
/// Create a copy of XpHistoryPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XpHistoryPointCopyWith<XpHistoryPoint> get copyWith => _$XpHistoryPointCopyWithImpl<XpHistoryPoint>(this as XpHistoryPoint, _$identity);

  /// Serializes this XpHistoryPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XpHistoryPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XpHistoryPoint&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.xp, _this.xp) || other.xp == _this.xp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XpHistoryPoint;
  return Object.hash(runtimeType,_this.date,_this.xp);
}

@override
String toString() {
  final _this = this as XpHistoryPoint;
  return 'XpHistoryPoint(date: ${_this.date}, xp: ${_this.xp})';
}


}

/// @nodoc
abstract mixin class $XpHistoryPointCopyWith<$Res>  {
  factory $XpHistoryPointCopyWith(XpHistoryPoint value, $Res Function(XpHistoryPoint) _then) = _$XpHistoryPointCopyWithImpl;
@useResult
$Res call({
 String date, int xp
});




}
/// @nodoc
class _$XpHistoryPointCopyWithImpl<$Res>
    implements $XpHistoryPointCopyWith<$Res> {
  _$XpHistoryPointCopyWithImpl(this._self, this._then);

  final XpHistoryPoint _self;
  final $Res Function(XpHistoryPoint) _then;

/// Create a copy of XpHistoryPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? xp = null,}) {
  return _then(XpHistoryPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [XpHistoryPoint].
extension XpHistoryPointPatterns on XpHistoryPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XpHistoryPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XpHistoryPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XpHistoryPoint value)  $default,){
final _that = this;
switch (_that) {
case _XpHistoryPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XpHistoryPoint value)?  $default,){
final _that = this;
switch (_that) {
case _XpHistoryPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int xp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XpHistoryPoint() when $default != null:
return $default(_that.date,_that.xp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int xp)  $default,) {final _that = this;
switch (_that) {
case _XpHistoryPoint():
return $default(_that.date,_that.xp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int xp)?  $default,) {final _that = this;
switch (_that) {
case _XpHistoryPoint() when $default != null:
return $default(_that.date,_that.xp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XpHistoryPoint implements XpHistoryPoint {
  const _XpHistoryPoint({required this.date, required this.xp});
  factory _XpHistoryPoint.fromJson(Map<String, dynamic> json) => _$XpHistoryPointFromJson(json);

@override final  String date;
@override final  int xp;

/// Create a copy of XpHistoryPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XpHistoryPointCopyWith<_XpHistoryPoint> get copyWith => __$XpHistoryPointCopyWithImpl<_XpHistoryPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XpHistoryPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XpHistoryPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.xp, xp) || other.xp == xp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,xp);
}

@override
String toString() {
    return 'XpHistoryPoint(date: $date, xp: $xp)';
}


}

/// @nodoc
abstract mixin class _$XpHistoryPointCopyWith<$Res> implements $XpHistoryPointCopyWith<$Res> {
  factory _$XpHistoryPointCopyWith(_XpHistoryPoint value, $Res Function(_XpHistoryPoint) _then) = __$XpHistoryPointCopyWithImpl;
@override @useResult
$Res call({
 String date, int xp
});




}
/// @nodoc
class __$XpHistoryPointCopyWithImpl<$Res>
    implements _$XpHistoryPointCopyWith<$Res> {
  __$XpHistoryPointCopyWithImpl(this._self, this._then);

  final _XpHistoryPoint _self;
  final $Res Function(_XpHistoryPoint) _then;

/// Create a copy of XpHistoryPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? xp = null,}) {
  return _then(_XpHistoryPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
