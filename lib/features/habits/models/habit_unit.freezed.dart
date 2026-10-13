// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_unit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitUnit {

 String get id; String get name; String? get abbreviation;@JsonKey(name: 'min_value') double get minValue;@JsonKey(name: 'max_value') double get maxValue;@JsonKey(name: 'step_size') double? get stepSize;
/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<HabitUnit> get copyWith => _$HabitUnitCopyWithImpl<HabitUnit>(this as HabitUnit, _$identity);

  /// Serializes this HabitUnit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitUnit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitUnit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.abbreviation, _this.abbreviation) || other.abbreviation == _this.abbreviation)&&(identical(other.minValue, _this.minValue) || other.minValue == _this.minValue)&&(identical(other.maxValue, _this.maxValue) || other.maxValue == _this.maxValue)&&(identical(other.stepSize, _this.stepSize) || other.stepSize == _this.stepSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitUnit;
  return Object.hash(runtimeType,_this.id,_this.name,_this.abbreviation,_this.minValue,_this.maxValue,_this.stepSize);
}

@override
String toString() {
  final _this = this as HabitUnit;
  return 'HabitUnit(id: ${_this.id}, name: ${_this.name}, abbreviation: ${_this.abbreviation}, minValue: ${_this.minValue}, maxValue: ${_this.maxValue}, stepSize: ${_this.stepSize})';
}


}

/// @nodoc
abstract mixin class $HabitUnitCopyWith<$Res>  {
  factory $HabitUnitCopyWith(HabitUnit value, $Res Function(HabitUnit) _then) = _$HabitUnitCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? abbreviation,@JsonKey(name: 'min_value') double minValue,@JsonKey(name: 'max_value') double maxValue,@JsonKey(name: 'step_size') double? stepSize
});




}
/// @nodoc
class _$HabitUnitCopyWithImpl<$Res>
    implements $HabitUnitCopyWith<$Res> {
  _$HabitUnitCopyWithImpl(this._self, this._then);

  final HabitUnit _self;
  final $Res Function(HabitUnit) _then;

/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? abbreviation = freezed,Object? minValue = null,Object? maxValue = null,Object? stepSize = freezed,}) {
  return _then(HabitUnit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,abbreviation: freezed == abbreviation ? _self.abbreviation : abbreviation // ignore: cast_nullable_to_non_nullable
as String?,minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as double,maxValue: null == maxValue ? _self.maxValue : maxValue // ignore: cast_nullable_to_non_nullable
as double,stepSize: freezed == stepSize ? _self.stepSize : stepSize // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitUnit].
extension HabitUnitPatterns on HabitUnit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitUnit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitUnit value)  $default,){
final _that = this;
switch (_that) {
case _HabitUnit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitUnit value)?  $default,){
final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? abbreviation, @JsonKey(name: 'min_value')  double minValue, @JsonKey(name: 'max_value')  double maxValue, @JsonKey(name: 'step_size')  double? stepSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
return $default(_that.id,_that.name,_that.abbreviation,_that.minValue,_that.maxValue,_that.stepSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? abbreviation, @JsonKey(name: 'min_value')  double minValue, @JsonKey(name: 'max_value')  double maxValue, @JsonKey(name: 'step_size')  double? stepSize)  $default,) {final _that = this;
switch (_that) {
case _HabitUnit():
return $default(_that.id,_that.name,_that.abbreviation,_that.minValue,_that.maxValue,_that.stepSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? abbreviation, @JsonKey(name: 'min_value')  double minValue, @JsonKey(name: 'max_value')  double maxValue, @JsonKey(name: 'step_size')  double? stepSize)?  $default,) {final _that = this;
switch (_that) {
case _HabitUnit() when $default != null:
return $default(_that.id,_that.name,_that.abbreviation,_that.minValue,_that.maxValue,_that.stepSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitUnit implements HabitUnit {
  const _HabitUnit({required this.id, required this.name, this.abbreviation, @JsonKey(name: 'min_value') required this.minValue, @JsonKey(name: 'max_value') required this.maxValue, @JsonKey(name: 'step_size') this.stepSize});
  factory _HabitUnit.fromJson(Map<String, dynamic> json) => _$HabitUnitFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? abbreviation;
@override@JsonKey(name: 'min_value') final  double minValue;
@override@JsonKey(name: 'max_value') final  double maxValue;
@override@JsonKey(name: 'step_size') final  double? stepSize;

/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitUnitCopyWith<_HabitUnit> get copyWith => __$HabitUnitCopyWithImpl<_HabitUnit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitUnitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitUnit&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.abbreviation, abbreviation) || other.abbreviation == abbreviation)&&(identical(other.minValue, minValue) || other.minValue == minValue)&&(identical(other.maxValue, maxValue) || other.maxValue == maxValue)&&(identical(other.stepSize, stepSize) || other.stepSize == stepSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,abbreviation,minValue,maxValue,stepSize);
}

@override
String toString() {
    return 'HabitUnit(id: $id, name: $name, abbreviation: $abbreviation, minValue: $minValue, maxValue: $maxValue, stepSize: $stepSize)';
}


}

/// @nodoc
abstract mixin class _$HabitUnitCopyWith<$Res> implements $HabitUnitCopyWith<$Res> {
  factory _$HabitUnitCopyWith(_HabitUnit value, $Res Function(_HabitUnit) _then) = __$HabitUnitCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? abbreviation,@JsonKey(name: 'min_value') double minValue,@JsonKey(name: 'max_value') double maxValue,@JsonKey(name: 'step_size') double? stepSize
});




}
/// @nodoc
class __$HabitUnitCopyWithImpl<$Res>
    implements _$HabitUnitCopyWith<$Res> {
  __$HabitUnitCopyWithImpl(this._self, this._then);

  final _HabitUnit _self;
  final $Res Function(_HabitUnit) _then;

/// Create a copy of HabitUnit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? abbreviation = freezed,Object? minValue = null,Object? maxValue = null,Object? stepSize = freezed,}) {
  return _then(_HabitUnit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,abbreviation: freezed == abbreviation ? _self.abbreviation : abbreviation // ignore: cast_nullable_to_non_nullable
as String?,minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as double,maxValue: null == maxValue ? _self.maxValue : maxValue // ignore: cast_nullable_to_non_nullable
as double,stepSize: freezed == stepSize ? _self.stepSize : stepSize // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
