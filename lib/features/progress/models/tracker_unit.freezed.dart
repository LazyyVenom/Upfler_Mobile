// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracker_unit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackerUnit {

 String get id; String get label; String get value; UnitPosition get position; String get category;@JsonKey(name: 'is_system') bool get isSystem;
/// Create a copy of TrackerUnit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerUnitCopyWith<TrackerUnit> get copyWith => _$TrackerUnitCopyWithImpl<TrackerUnit>(this as TrackerUnit, _$identity);

  /// Serializes this TrackerUnit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerUnit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerUnit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.isSystem, _this.isSystem) || other.isSystem == _this.isSystem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerUnit;
  return Object.hash(runtimeType,_this.id,_this.label,_this.value,_this.position,_this.category,_this.isSystem);
}

@override
String toString() {
  final _this = this as TrackerUnit;
  return 'TrackerUnit(id: ${_this.id}, label: ${_this.label}, value: ${_this.value}, position: ${_this.position}, category: ${_this.category}, isSystem: ${_this.isSystem})';
}


}

/// @nodoc
abstract mixin class $TrackerUnitCopyWith<$Res>  {
  factory $TrackerUnitCopyWith(TrackerUnit value, $Res Function(TrackerUnit) _then) = _$TrackerUnitCopyWithImpl;
@useResult
$Res call({
 String id, String label, String value, UnitPosition position, String category,@JsonKey(name: 'is_system') bool isSystem
});




}
/// @nodoc
class _$TrackerUnitCopyWithImpl<$Res>
    implements $TrackerUnitCopyWith<$Res> {
  _$TrackerUnitCopyWithImpl(this._self, this._then);

  final TrackerUnit _self;
  final $Res Function(TrackerUnit) _then;

/// Create a copy of TrackerUnit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? value = null,Object? position = null,Object? category = null,Object? isSystem = null,}) {
  return _then(TrackerUnit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as UnitPosition,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerUnit].
extension TrackerUnitPatterns on TrackerUnit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerUnit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerUnit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerUnit value)  $default,){
final _that = this;
switch (_that) {
case _TrackerUnit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerUnit value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerUnit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String value,  UnitPosition position,  String category, @JsonKey(name: 'is_system')  bool isSystem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerUnit() when $default != null:
return $default(_that.id,_that.label,_that.value,_that.position,_that.category,_that.isSystem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String value,  UnitPosition position,  String category, @JsonKey(name: 'is_system')  bool isSystem)  $default,) {final _that = this;
switch (_that) {
case _TrackerUnit():
return $default(_that.id,_that.label,_that.value,_that.position,_that.category,_that.isSystem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String value,  UnitPosition position,  String category, @JsonKey(name: 'is_system')  bool isSystem)?  $default,) {final _that = this;
switch (_that) {
case _TrackerUnit() when $default != null:
return $default(_that.id,_that.label,_that.value,_that.position,_that.category,_that.isSystem);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerUnit implements TrackerUnit {
  const _TrackerUnit({required this.id, required this.label, required this.value, required this.position, required this.category, @JsonKey(name: 'is_system') required this.isSystem});
  factory _TrackerUnit.fromJson(Map<String, dynamic> json) => _$TrackerUnitFromJson(json);

@override final  String id;
@override final  String label;
@override final  String value;
@override final  UnitPosition position;
@override final  String category;
@override@JsonKey(name: 'is_system') final  bool isSystem;

/// Create a copy of TrackerUnit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerUnitCopyWith<_TrackerUnit> get copyWith => __$TrackerUnitCopyWithImpl<_TrackerUnit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerUnitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerUnit&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.position, position) || other.position == position)&&(identical(other.category, category) || other.category == category)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,value,position,category,isSystem);
}

@override
String toString() {
    return 'TrackerUnit(id: $id, label: $label, value: $value, position: $position, category: $category, isSystem: $isSystem)';
}


}

/// @nodoc
abstract mixin class _$TrackerUnitCopyWith<$Res> implements $TrackerUnitCopyWith<$Res> {
  factory _$TrackerUnitCopyWith(_TrackerUnit value, $Res Function(_TrackerUnit) _then) = __$TrackerUnitCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String value, UnitPosition position, String category,@JsonKey(name: 'is_system') bool isSystem
});




}
/// @nodoc
class __$TrackerUnitCopyWithImpl<$Res>
    implements _$TrackerUnitCopyWith<$Res> {
  __$TrackerUnitCopyWithImpl(this._self, this._then);

  final _TrackerUnit _self;
  final $Res Function(_TrackerUnit) _then;

/// Create a copy of TrackerUnit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? value = null,Object? position = null,Object? category = null,Object? isSystem = null,}) {
  return _then(_TrackerUnit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as UnitPosition,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TrackerUnitCreate {

 String get label; String get value; UnitPosition get position; String get category;
/// Create a copy of TrackerUnitCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerUnitCreateCopyWith<TrackerUnitCreate> get copyWith => _$TrackerUnitCreateCopyWithImpl<TrackerUnitCreate>(this as TrackerUnitCreate, _$identity);

  /// Serializes this TrackerUnitCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerUnitCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerUnitCreate&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.category, _this.category) || other.category == _this.category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerUnitCreate;
  return Object.hash(runtimeType,_this.label,_this.value,_this.position,_this.category);
}

@override
String toString() {
  final _this = this as TrackerUnitCreate;
  return 'TrackerUnitCreate(label: ${_this.label}, value: ${_this.value}, position: ${_this.position}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $TrackerUnitCreateCopyWith<$Res>  {
  factory $TrackerUnitCreateCopyWith(TrackerUnitCreate value, $Res Function(TrackerUnitCreate) _then) = _$TrackerUnitCreateCopyWithImpl;
@useResult
$Res call({
 String label, String value, UnitPosition position, String category
});




}
/// @nodoc
class _$TrackerUnitCreateCopyWithImpl<$Res>
    implements $TrackerUnitCreateCopyWith<$Res> {
  _$TrackerUnitCreateCopyWithImpl(this._self, this._then);

  final TrackerUnitCreate _self;
  final $Res Function(TrackerUnitCreate) _then;

/// Create a copy of TrackerUnitCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,Object? position = null,Object? category = null,}) {
  return _then(TrackerUnitCreate(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as UnitPosition,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerUnitCreate].
extension TrackerUnitCreatePatterns on TrackerUnitCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerUnitCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerUnitCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerUnitCreate value)  $default,){
final _that = this;
switch (_that) {
case _TrackerUnitCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerUnitCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerUnitCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value,  UnitPosition position,  String category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerUnitCreate() when $default != null:
return $default(_that.label,_that.value,_that.position,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value,  UnitPosition position,  String category)  $default,) {final _that = this;
switch (_that) {
case _TrackerUnitCreate():
return $default(_that.label,_that.value,_that.position,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value,  UnitPosition position,  String category)?  $default,) {final _that = this;
switch (_that) {
case _TrackerUnitCreate() when $default != null:
return $default(_that.label,_that.value,_that.position,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerUnitCreate implements TrackerUnitCreate {
  const _TrackerUnitCreate({required this.label, required this.value, this.position = UnitPosition.suffix, this.category = 'custom'});
  factory _TrackerUnitCreate.fromJson(Map<String, dynamic> json) => _$TrackerUnitCreateFromJson(json);

@override final  String label;
@override final  String value;
@override@JsonKey() final  UnitPosition position;
@override@JsonKey() final  String category;

/// Create a copy of TrackerUnitCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerUnitCreateCopyWith<_TrackerUnitCreate> get copyWith => __$TrackerUnitCreateCopyWithImpl<_TrackerUnitCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerUnitCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerUnitCreate&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.position, position) || other.position == position)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value,position,category);
}

@override
String toString() {
    return 'TrackerUnitCreate(label: $label, value: $value, position: $position, category: $category)';
}


}

/// @nodoc
abstract mixin class _$TrackerUnitCreateCopyWith<$Res> implements $TrackerUnitCreateCopyWith<$Res> {
  factory _$TrackerUnitCreateCopyWith(_TrackerUnitCreate value, $Res Function(_TrackerUnitCreate) _then) = __$TrackerUnitCreateCopyWithImpl;
@override @useResult
$Res call({
 String label, String value, UnitPosition position, String category
});




}
/// @nodoc
class __$TrackerUnitCreateCopyWithImpl<$Res>
    implements _$TrackerUnitCreateCopyWith<$Res> {
  __$TrackerUnitCreateCopyWithImpl(this._self, this._then);

  final _TrackerUnitCreate _self;
  final $Res Function(_TrackerUnitCreate) _then;

/// Create a copy of TrackerUnitCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,Object? position = null,Object? category = null,}) {
  return _then(_TrackerUnitCreate(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as UnitPosition,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
