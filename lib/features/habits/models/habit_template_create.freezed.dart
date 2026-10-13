// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_template_create.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitTemplateCreate {

@JsonKey(name: 'category_id') String get categoryId; String get name;@JsonKey(name: 'icon_id') String? get iconId;@JsonKey(name: 'habit_type') HabitType get habitType;@JsonKey(name: 'unit_id') String get unitId;
/// Create a copy of HabitTemplateCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTemplateCreateCopyWith<HabitTemplateCreate> get copyWith => _$HabitTemplateCreateCopyWithImpl<HabitTemplateCreate>(this as HabitTemplateCreate, _$identity);

  /// Serializes this HabitTemplateCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitTemplateCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTemplateCreate&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iconId, _this.iconId) || other.iconId == _this.iconId)&&(identical(other.habitType, _this.habitType) || other.habitType == _this.habitType)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitTemplateCreate;
  return Object.hash(runtimeType,_this.categoryId,_this.name,_this.iconId,_this.habitType,_this.unitId);
}

@override
String toString() {
  final _this = this as HabitTemplateCreate;
  return 'HabitTemplateCreate(categoryId: ${_this.categoryId}, name: ${_this.name}, iconId: ${_this.iconId}, habitType: ${_this.habitType}, unitId: ${_this.unitId})';
}


}

/// @nodoc
abstract mixin class $HabitTemplateCreateCopyWith<$Res>  {
  factory $HabitTemplateCreateCopyWith(HabitTemplateCreate value, $Res Function(HabitTemplateCreate) _then) = _$HabitTemplateCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'category_id') String categoryId, String name,@JsonKey(name: 'icon_id') String? iconId,@JsonKey(name: 'habit_type') HabitType habitType,@JsonKey(name: 'unit_id') String unitId
});




}
/// @nodoc
class _$HabitTemplateCreateCopyWithImpl<$Res>
    implements $HabitTemplateCreateCopyWith<$Res> {
  _$HabitTemplateCreateCopyWithImpl(this._self, this._then);

  final HabitTemplateCreate _self;
  final $Res Function(HabitTemplateCreate) _then;

/// Create a copy of HabitTemplateCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? name = null,Object? iconId = freezed,Object? habitType = null,Object? unitId = null,}) {
  return _then(HabitTemplateCreate(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconId: freezed == iconId ? _self.iconId : iconId // ignore: cast_nullable_to_non_nullable
as String?,habitType: null == habitType ? _self.habitType : habitType // ignore: cast_nullable_to_non_nullable
as HabitType,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTemplateCreate].
extension HabitTemplateCreatePatterns on HabitTemplateCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitTemplateCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitTemplateCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitTemplateCreate value)  $default,){
final _that = this;
switch (_that) {
case _HabitTemplateCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitTemplateCreate value)?  $default,){
final _that = this;
switch (_that) {
case _HabitTemplateCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'category_id')  String categoryId,  String name, @JsonKey(name: 'icon_id')  String? iconId, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'unit_id')  String unitId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitTemplateCreate() when $default != null:
return $default(_that.categoryId,_that.name,_that.iconId,_that.habitType,_that.unitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'category_id')  String categoryId,  String name, @JsonKey(name: 'icon_id')  String? iconId, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'unit_id')  String unitId)  $default,) {final _that = this;
switch (_that) {
case _HabitTemplateCreate():
return $default(_that.categoryId,_that.name,_that.iconId,_that.habitType,_that.unitId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'category_id')  String categoryId,  String name, @JsonKey(name: 'icon_id')  String? iconId, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'unit_id')  String unitId)?  $default,) {final _that = this;
switch (_that) {
case _HabitTemplateCreate() when $default != null:
return $default(_that.categoryId,_that.name,_that.iconId,_that.habitType,_that.unitId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitTemplateCreate implements HabitTemplateCreate {
  const _HabitTemplateCreate({@JsonKey(name: 'category_id') required this.categoryId, required this.name, @JsonKey(name: 'icon_id') this.iconId, @JsonKey(name: 'habit_type') this.habitType = HabitType.positive, @JsonKey(name: 'unit_id') required this.unitId});
  factory _HabitTemplateCreate.fromJson(Map<String, dynamic> json) => _$HabitTemplateCreateFromJson(json);

@override@JsonKey(name: 'category_id') final  String categoryId;
@override final  String name;
@override@JsonKey(name: 'icon_id') final  String? iconId;
@override@JsonKey(name: 'habit_type') final  HabitType habitType;
@override@JsonKey(name: 'unit_id') final  String unitId;

/// Create a copy of HabitTemplateCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitTemplateCreateCopyWith<_HabitTemplateCreate> get copyWith => __$HabitTemplateCreateCopyWithImpl<_HabitTemplateCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitTemplateCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitTemplateCreate&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.iconId, iconId) || other.iconId == iconId)&&(identical(other.habitType, habitType) || other.habitType == habitType)&&(identical(other.unitId, unitId) || other.unitId == unitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,name,iconId,habitType,unitId);
}

@override
String toString() {
    return 'HabitTemplateCreate(categoryId: $categoryId, name: $name, iconId: $iconId, habitType: $habitType, unitId: $unitId)';
}


}

/// @nodoc
abstract mixin class _$HabitTemplateCreateCopyWith<$Res> implements $HabitTemplateCreateCopyWith<$Res> {
  factory _$HabitTemplateCreateCopyWith(_HabitTemplateCreate value, $Res Function(_HabitTemplateCreate) _then) = __$HabitTemplateCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'category_id') String categoryId, String name,@JsonKey(name: 'icon_id') String? iconId,@JsonKey(name: 'habit_type') HabitType habitType,@JsonKey(name: 'unit_id') String unitId
});




}
/// @nodoc
class __$HabitTemplateCreateCopyWithImpl<$Res>
    implements _$HabitTemplateCreateCopyWith<$Res> {
  __$HabitTemplateCreateCopyWithImpl(this._self, this._then);

  final _HabitTemplateCreate _self;
  final $Res Function(_HabitTemplateCreate) _then;

/// Create a copy of HabitTemplateCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? name = null,Object? iconId = freezed,Object? habitType = null,Object? unitId = null,}) {
  return _then(_HabitTemplateCreate(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconId: freezed == iconId ? _self.iconId : iconId // ignore: cast_nullable_to_non_nullable
as String?,habitType: null == habitType ? _self.habitType : habitType // ignore: cast_nullable_to_non_nullable
as HabitType,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HabitTemplateCreated {

 String get id;@JsonKey(name: 'category_id') String get categoryId; String get name;@JsonKey(name: 'icon_id') String? get iconId;@JsonKey(name: 'habit_type') HabitType get habitType;@JsonKey(name: 'is_approved') bool get isApproved;@JsonKey(name: 'unit_id') String get unitId;
/// Create a copy of HabitTemplateCreated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTemplateCreatedCopyWith<HabitTemplateCreated> get copyWith => _$HabitTemplateCreatedCopyWithImpl<HabitTemplateCreated>(this as HabitTemplateCreated, _$identity);

  /// Serializes this HabitTemplateCreated to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitTemplateCreated;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTemplateCreated&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iconId, _this.iconId) || other.iconId == _this.iconId)&&(identical(other.habitType, _this.habitType) || other.habitType == _this.habitType)&&(identical(other.isApproved, _this.isApproved) || other.isApproved == _this.isApproved)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitTemplateCreated;
  return Object.hash(runtimeType,_this.id,_this.categoryId,_this.name,_this.iconId,_this.habitType,_this.isApproved,_this.unitId);
}

@override
String toString() {
  final _this = this as HabitTemplateCreated;
  return 'HabitTemplateCreated(id: ${_this.id}, categoryId: ${_this.categoryId}, name: ${_this.name}, iconId: ${_this.iconId}, habitType: ${_this.habitType}, isApproved: ${_this.isApproved}, unitId: ${_this.unitId})';
}


}

/// @nodoc
abstract mixin class $HabitTemplateCreatedCopyWith<$Res>  {
  factory $HabitTemplateCreatedCopyWith(HabitTemplateCreated value, $Res Function(HabitTemplateCreated) _then) = _$HabitTemplateCreatedCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'category_id') String categoryId, String name,@JsonKey(name: 'icon_id') String? iconId,@JsonKey(name: 'habit_type') HabitType habitType,@JsonKey(name: 'is_approved') bool isApproved,@JsonKey(name: 'unit_id') String unitId
});




}
/// @nodoc
class _$HabitTemplateCreatedCopyWithImpl<$Res>
    implements $HabitTemplateCreatedCopyWith<$Res> {
  _$HabitTemplateCreatedCopyWithImpl(this._self, this._then);

  final HabitTemplateCreated _self;
  final $Res Function(HabitTemplateCreated) _then;

/// Create a copy of HabitTemplateCreated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? name = null,Object? iconId = freezed,Object? habitType = null,Object? isApproved = null,Object? unitId = null,}) {
  return _then(HabitTemplateCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconId: freezed == iconId ? _self.iconId : iconId // ignore: cast_nullable_to_non_nullable
as String?,habitType: null == habitType ? _self.habitType : habitType // ignore: cast_nullable_to_non_nullable
as HabitType,isApproved: null == isApproved ? _self.isApproved : isApproved // ignore: cast_nullable_to_non_nullable
as bool,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTemplateCreated].
extension HabitTemplateCreatedPatterns on HabitTemplateCreated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitTemplateCreated value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitTemplateCreated() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitTemplateCreated value)  $default,){
final _that = this;
switch (_that) {
case _HabitTemplateCreated():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitTemplateCreated value)?  $default,){
final _that = this;
switch (_that) {
case _HabitTemplateCreated() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'category_id')  String categoryId,  String name, @JsonKey(name: 'icon_id')  String? iconId, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'is_approved')  bool isApproved, @JsonKey(name: 'unit_id')  String unitId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitTemplateCreated() when $default != null:
return $default(_that.id,_that.categoryId,_that.name,_that.iconId,_that.habitType,_that.isApproved,_that.unitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'category_id')  String categoryId,  String name, @JsonKey(name: 'icon_id')  String? iconId, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'is_approved')  bool isApproved, @JsonKey(name: 'unit_id')  String unitId)  $default,) {final _that = this;
switch (_that) {
case _HabitTemplateCreated():
return $default(_that.id,_that.categoryId,_that.name,_that.iconId,_that.habitType,_that.isApproved,_that.unitId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'category_id')  String categoryId,  String name, @JsonKey(name: 'icon_id')  String? iconId, @JsonKey(name: 'habit_type')  HabitType habitType, @JsonKey(name: 'is_approved')  bool isApproved, @JsonKey(name: 'unit_id')  String unitId)?  $default,) {final _that = this;
switch (_that) {
case _HabitTemplateCreated() when $default != null:
return $default(_that.id,_that.categoryId,_that.name,_that.iconId,_that.habitType,_that.isApproved,_that.unitId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitTemplateCreated implements HabitTemplateCreated {
  const _HabitTemplateCreated({required this.id, @JsonKey(name: 'category_id') required this.categoryId, required this.name, @JsonKey(name: 'icon_id') this.iconId, @JsonKey(name: 'habit_type') required this.habitType, @JsonKey(name: 'is_approved') required this.isApproved, @JsonKey(name: 'unit_id') required this.unitId});
  factory _HabitTemplateCreated.fromJson(Map<String, dynamic> json) => _$HabitTemplateCreatedFromJson(json);

@override final  String id;
@override@JsonKey(name: 'category_id') final  String categoryId;
@override final  String name;
@override@JsonKey(name: 'icon_id') final  String? iconId;
@override@JsonKey(name: 'habit_type') final  HabitType habitType;
@override@JsonKey(name: 'is_approved') final  bool isApproved;
@override@JsonKey(name: 'unit_id') final  String unitId;

/// Create a copy of HabitTemplateCreated
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitTemplateCreatedCopyWith<_HabitTemplateCreated> get copyWith => __$HabitTemplateCreatedCopyWithImpl<_HabitTemplateCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitTemplateCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitTemplateCreated&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.iconId, iconId) || other.iconId == iconId)&&(identical(other.habitType, habitType) || other.habitType == habitType)&&(identical(other.isApproved, isApproved) || other.isApproved == isApproved)&&(identical(other.unitId, unitId) || other.unitId == unitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,categoryId,name,iconId,habitType,isApproved,unitId);
}

@override
String toString() {
    return 'HabitTemplateCreated(id: $id, categoryId: $categoryId, name: $name, iconId: $iconId, habitType: $habitType, isApproved: $isApproved, unitId: $unitId)';
}


}

/// @nodoc
abstract mixin class _$HabitTemplateCreatedCopyWith<$Res> implements $HabitTemplateCreatedCopyWith<$Res> {
  factory _$HabitTemplateCreatedCopyWith(_HabitTemplateCreated value, $Res Function(_HabitTemplateCreated) _then) = __$HabitTemplateCreatedCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'category_id') String categoryId, String name,@JsonKey(name: 'icon_id') String? iconId,@JsonKey(name: 'habit_type') HabitType habitType,@JsonKey(name: 'is_approved') bool isApproved,@JsonKey(name: 'unit_id') String unitId
});




}
/// @nodoc
class __$HabitTemplateCreatedCopyWithImpl<$Res>
    implements _$HabitTemplateCreatedCopyWith<$Res> {
  __$HabitTemplateCreatedCopyWithImpl(this._self, this._then);

  final _HabitTemplateCreated _self;
  final $Res Function(_HabitTemplateCreated) _then;

/// Create a copy of HabitTemplateCreated
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? name = null,Object? iconId = freezed,Object? habitType = null,Object? isApproved = null,Object? unitId = null,}) {
  return _then(_HabitTemplateCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconId: freezed == iconId ? _self.iconId : iconId // ignore: cast_nullable_to_non_nullable
as String?,habitType: null == habitType ? _self.habitType : habitType // ignore: cast_nullable_to_non_nullable
as HabitType,isApproved: null == isApproved ? _self.isApproved : isApproved // ignore: cast_nullable_to_non_nullable
as bool,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
