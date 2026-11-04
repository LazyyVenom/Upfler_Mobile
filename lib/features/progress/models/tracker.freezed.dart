// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Tracker {

 String get id; String get title;@JsonKey(name: 'current_value') double get currentValue;@JsonKey(name: 'target_value') double get targetValue;@JsonKey(name: 'unit_label') String? get unitLabel;@JsonKey(name: 'unit_position') UnitPosition get unitPosition; double get step;@JsonKey(name: 'color_theme') String? get colorTheme;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of Tracker
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerCopyWith<Tracker> get copyWith => _$TrackerCopyWithImpl<Tracker>(this as Tracker, _$identity);

  /// Serializes this Tracker to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Tracker;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tracker&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.currentValue, _this.currentValue) || other.currentValue == _this.currentValue)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.unitLabel, _this.unitLabel) || other.unitLabel == _this.unitLabel)&&(identical(other.unitPosition, _this.unitPosition) || other.unitPosition == _this.unitPosition)&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.colorTheme, _this.colorTheme) || other.colorTheme == _this.colorTheme)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Tracker;
  return Object.hash(runtimeType,_this.id,_this.title,_this.currentValue,_this.targetValue,_this.unitLabel,_this.unitPosition,_this.step,_this.colorTheme,_this.publishingType,_this.createdAt);
}

@override
String toString() {
  final _this = this as Tracker;
  return 'Tracker(id: ${_this.id}, title: ${_this.title}, currentValue: ${_this.currentValue}, targetValue: ${_this.targetValue}, unitLabel: ${_this.unitLabel}, unitPosition: ${_this.unitPosition}, step: ${_this.step}, colorTheme: ${_this.colorTheme}, publishingType: ${_this.publishingType}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $TrackerCopyWith<$Res>  {
  factory $TrackerCopyWith(Tracker value, $Res Function(Tracker) _then) = _$TrackerCopyWithImpl;
@useResult
$Res call({
 String id, String title,@JsonKey(name: 'current_value') double currentValue,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'unit_label') String? unitLabel,@JsonKey(name: 'unit_position') UnitPosition unitPosition, double step,@JsonKey(name: 'color_theme') String? colorTheme,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$TrackerCopyWithImpl<$Res>
    implements $TrackerCopyWith<$Res> {
  _$TrackerCopyWithImpl(this._self, this._then);

  final Tracker _self;
  final $Res Function(Tracker) _then;

/// Create a copy of Tracker
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? currentValue = null,Object? targetValue = null,Object? unitLabel = freezed,Object? unitPosition = null,Object? step = null,Object? colorTheme = freezed,Object? publishingType = freezed,Object? createdAt = null,}) {
  return _then(Tracker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,currentValue: null == currentValue ? _self.currentValue : currentValue // ignore: cast_nullable_to_non_nullable
as double,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,unitLabel: freezed == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String?,unitPosition: null == unitPosition ? _self.unitPosition : unitPosition // ignore: cast_nullable_to_non_nullable
as UnitPosition,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as double,colorTheme: freezed == colorTheme ? _self.colorTheme : colorTheme // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Tracker].
extension TrackerPatterns on Tracker {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tracker value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tracker() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tracker value)  $default,){
final _that = this;
switch (_that) {
case _Tracker():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tracker value)?  $default,){
final _that = this;
switch (_that) {
case _Tracker() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'current_value')  double currentValue, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition unitPosition,  double step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tracker() when $default != null:
return $default(_that.id,_that.title,_that.currentValue,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'current_value')  double currentValue, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition unitPosition,  double step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Tracker():
return $default(_that.id,_that.title,_that.currentValue,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title, @JsonKey(name: 'current_value')  double currentValue, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition unitPosition,  double step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Tracker() when $default != null:
return $default(_that.id,_that.title,_that.currentValue,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tracker implements Tracker {
  const _Tracker({required this.id, required this.title, @JsonKey(name: 'current_value') required this.currentValue, @JsonKey(name: 'target_value') required this.targetValue, @JsonKey(name: 'unit_label') this.unitLabel, @JsonKey(name: 'unit_position') required this.unitPosition, required this.step, @JsonKey(name: 'color_theme') this.colorTheme, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(name: 'created_at') required this.createdAt});
  factory _Tracker.fromJson(Map<String, dynamic> json) => _$TrackerFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey(name: 'current_value') final  double currentValue;
@override@JsonKey(name: 'target_value') final  double targetValue;
@override@JsonKey(name: 'unit_label') final  String? unitLabel;
@override@JsonKey(name: 'unit_position') final  UnitPosition unitPosition;
@override final  double step;
@override@JsonKey(name: 'color_theme') final  String? colorTheme;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of Tracker
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerCopyWith<_Tracker> get copyWith => __$TrackerCopyWithImpl<_Tracker>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tracker&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.currentValue, currentValue) || other.currentValue == currentValue)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.unitPosition, unitPosition) || other.unitPosition == unitPosition)&&(identical(other.step, step) || other.step == step)&&(identical(other.colorTheme, colorTheme) || other.colorTheme == colorTheme)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,currentValue,targetValue,unitLabel,unitPosition,step,colorTheme,publishingType,createdAt);
}

@override
String toString() {
    return 'Tracker(id: $id, title: $title, currentValue: $currentValue, targetValue: $targetValue, unitLabel: $unitLabel, unitPosition: $unitPosition, step: $step, colorTheme: $colorTheme, publishingType: $publishingType, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TrackerCopyWith<$Res> implements $TrackerCopyWith<$Res> {
  factory _$TrackerCopyWith(_Tracker value, $Res Function(_Tracker) _then) = __$TrackerCopyWithImpl;
@override @useResult
$Res call({
 String id, String title,@JsonKey(name: 'current_value') double currentValue,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'unit_label') String? unitLabel,@JsonKey(name: 'unit_position') UnitPosition unitPosition, double step,@JsonKey(name: 'color_theme') String? colorTheme,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$TrackerCopyWithImpl<$Res>
    implements _$TrackerCopyWith<$Res> {
  __$TrackerCopyWithImpl(this._self, this._then);

  final _Tracker _self;
  final $Res Function(_Tracker) _then;

/// Create a copy of Tracker
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? currentValue = null,Object? targetValue = null,Object? unitLabel = freezed,Object? unitPosition = null,Object? step = null,Object? colorTheme = freezed,Object? publishingType = freezed,Object? createdAt = null,}) {
  return _then(_Tracker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,currentValue: null == currentValue ? _self.currentValue : currentValue // ignore: cast_nullable_to_non_nullable
as double,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,unitLabel: freezed == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String?,unitPosition: null == unitPosition ? _self.unitPosition : unitPosition // ignore: cast_nullable_to_non_nullable
as UnitPosition,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as double,colorTheme: freezed == colorTheme ? _self.colorTheme : colorTheme // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$TrackerCreate {

 String get title;@JsonKey(name: 'target_value') double get targetValue;@JsonKey(name: 'unit_label') String? get unitLabel;@JsonKey(name: 'unit_position') UnitPosition get unitPosition; double get step;@JsonKey(name: 'color_theme') String? get colorTheme;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;
/// Create a copy of TrackerCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerCreateCopyWith<TrackerCreate> get copyWith => _$TrackerCreateCopyWithImpl<TrackerCreate>(this as TrackerCreate, _$identity);

  /// Serializes this TrackerCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerCreate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.unitLabel, _this.unitLabel) || other.unitLabel == _this.unitLabel)&&(identical(other.unitPosition, _this.unitPosition) || other.unitPosition == _this.unitPosition)&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.colorTheme, _this.colorTheme) || other.colorTheme == _this.colorTheme)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerCreate;
  return Object.hash(runtimeType,_this.title,_this.targetValue,_this.unitLabel,_this.unitPosition,_this.step,_this.colorTheme,_this.publishingType);
}

@override
String toString() {
  final _this = this as TrackerCreate;
  return 'TrackerCreate(title: ${_this.title}, targetValue: ${_this.targetValue}, unitLabel: ${_this.unitLabel}, unitPosition: ${_this.unitPosition}, step: ${_this.step}, colorTheme: ${_this.colorTheme}, publishingType: ${_this.publishingType})';
}


}

/// @nodoc
abstract mixin class $TrackerCreateCopyWith<$Res>  {
  factory $TrackerCreateCopyWith(TrackerCreate value, $Res Function(TrackerCreate) _then) = _$TrackerCreateCopyWithImpl;
@useResult
$Res call({
 String title,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'unit_label') String? unitLabel,@JsonKey(name: 'unit_position') UnitPosition unitPosition, double step,@JsonKey(name: 'color_theme') String? colorTheme,@JsonKey(name: 'publishing_type') PublishingType? publishingType
});




}
/// @nodoc
class _$TrackerCreateCopyWithImpl<$Res>
    implements $TrackerCreateCopyWith<$Res> {
  _$TrackerCreateCopyWithImpl(this._self, this._then);

  final TrackerCreate _self;
  final $Res Function(TrackerCreate) _then;

/// Create a copy of TrackerCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? targetValue = null,Object? unitLabel = freezed,Object? unitPosition = null,Object? step = null,Object? colorTheme = freezed,Object? publishingType = freezed,}) {
  return _then(TrackerCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,unitLabel: freezed == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String?,unitPosition: null == unitPosition ? _self.unitPosition : unitPosition // ignore: cast_nullable_to_non_nullable
as UnitPosition,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as double,colorTheme: freezed == colorTheme ? _self.colorTheme : colorTheme // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerCreate].
extension TrackerCreatePatterns on TrackerCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerCreate value)  $default,){
final _that = this;
switch (_that) {
case _TrackerCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition unitPosition,  double step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerCreate() when $default != null:
return $default(_that.title,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition unitPosition,  double step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)  $default,) {final _that = this;
switch (_that) {
case _TrackerCreate():
return $default(_that.title,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition unitPosition,  double step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType)?  $default,) {final _that = this;
switch (_that) {
case _TrackerCreate() when $default != null:
return $default(_that.title,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerCreate implements TrackerCreate {
  const _TrackerCreate({required this.title, @JsonKey(name: 'target_value') required this.targetValue, @JsonKey(name: 'unit_label') this.unitLabel, @JsonKey(name: 'unit_position') this.unitPosition = UnitPosition.suffix, this.step = 1, @JsonKey(name: 'color_theme') this.colorTheme, @JsonKey(name: 'publishing_type') this.publishingType});
  factory _TrackerCreate.fromJson(Map<String, dynamic> json) => _$TrackerCreateFromJson(json);

@override final  String title;
@override@JsonKey(name: 'target_value') final  double targetValue;
@override@JsonKey(name: 'unit_label') final  String? unitLabel;
@override@JsonKey(name: 'unit_position') final  UnitPosition unitPosition;
@override@JsonKey() final  double step;
@override@JsonKey(name: 'color_theme') final  String? colorTheme;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;

/// Create a copy of TrackerCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerCreateCopyWith<_TrackerCreate> get copyWith => __$TrackerCreateCopyWithImpl<_TrackerCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.unitPosition, unitPosition) || other.unitPosition == unitPosition)&&(identical(other.step, step) || other.step == step)&&(identical(other.colorTheme, colorTheme) || other.colorTheme == colorTheme)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,targetValue,unitLabel,unitPosition,step,colorTheme,publishingType);
}

@override
String toString() {
    return 'TrackerCreate(title: $title, targetValue: $targetValue, unitLabel: $unitLabel, unitPosition: $unitPosition, step: $step, colorTheme: $colorTheme, publishingType: $publishingType)';
}


}

/// @nodoc
abstract mixin class _$TrackerCreateCopyWith<$Res> implements $TrackerCreateCopyWith<$Res> {
  factory _$TrackerCreateCopyWith(_TrackerCreate value, $Res Function(_TrackerCreate) _then) = __$TrackerCreateCopyWithImpl;
@override @useResult
$Res call({
 String title,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'unit_label') String? unitLabel,@JsonKey(name: 'unit_position') UnitPosition unitPosition, double step,@JsonKey(name: 'color_theme') String? colorTheme,@JsonKey(name: 'publishing_type') PublishingType? publishingType
});




}
/// @nodoc
class __$TrackerCreateCopyWithImpl<$Res>
    implements _$TrackerCreateCopyWith<$Res> {
  __$TrackerCreateCopyWithImpl(this._self, this._then);

  final _TrackerCreate _self;
  final $Res Function(_TrackerCreate) _then;

/// Create a copy of TrackerCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? targetValue = null,Object? unitLabel = freezed,Object? unitPosition = null,Object? step = null,Object? colorTheme = freezed,Object? publishingType = freezed,}) {
  return _then(_TrackerCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,unitLabel: freezed == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String?,unitPosition: null == unitPosition ? _self.unitPosition : unitPosition // ignore: cast_nullable_to_non_nullable
as UnitPosition,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as double,colorTheme: freezed == colorTheme ? _self.colorTheme : colorTheme // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,
  ));
}


}


/// @nodoc
mixin _$TrackerUpdate {

 String? get title;@JsonKey(name: 'target_value') double? get targetValue;@JsonKey(name: 'unit_label') String? get unitLabel;@JsonKey(name: 'unit_position') UnitPosition? get unitPosition; double? get step;@JsonKey(name: 'color_theme') String? get colorTheme;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearUnitLabel;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearColorTheme;
/// Create a copy of TrackerUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerUpdateCopyWith<TrackerUpdate> get copyWith => _$TrackerUpdateCopyWithImpl<TrackerUpdate>(this as TrackerUpdate, _$identity);

  /// Serializes this TrackerUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerUpdate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.unitLabel, _this.unitLabel) || other.unitLabel == _this.unitLabel)&&(identical(other.unitPosition, _this.unitPosition) || other.unitPosition == _this.unitPosition)&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.colorTheme, _this.colorTheme) || other.colorTheme == _this.colorTheme)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.clearUnitLabel, _this.clearUnitLabel) || other.clearUnitLabel == _this.clearUnitLabel)&&(identical(other.clearColorTheme, _this.clearColorTheme) || other.clearColorTheme == _this.clearColorTheme));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerUpdate;
  return Object.hash(runtimeType,_this.title,_this.targetValue,_this.unitLabel,_this.unitPosition,_this.step,_this.colorTheme,_this.publishingType,_this.clearUnitLabel,_this.clearColorTheme);
}

@override
String toString() {
  final _this = this as TrackerUpdate;
  return 'TrackerUpdate(title: ${_this.title}, targetValue: ${_this.targetValue}, unitLabel: ${_this.unitLabel}, unitPosition: ${_this.unitPosition}, step: ${_this.step}, colorTheme: ${_this.colorTheme}, publishingType: ${_this.publishingType}, clearUnitLabel: ${_this.clearUnitLabel}, clearColorTheme: ${_this.clearColorTheme})';
}


}

/// @nodoc
abstract mixin class $TrackerUpdateCopyWith<$Res>  {
  factory $TrackerUpdateCopyWith(TrackerUpdate value, $Res Function(TrackerUpdate) _then) = _$TrackerUpdateCopyWithImpl;
@useResult
$Res call({
 String? title,@JsonKey(name: 'target_value') double? targetValue,@JsonKey(name: 'unit_label') String? unitLabel,@JsonKey(name: 'unit_position') UnitPosition? unitPosition, double? step,@JsonKey(name: 'color_theme') String? colorTheme,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(includeToJson: false, includeFromJson: false) bool clearUnitLabel,@JsonKey(includeToJson: false, includeFromJson: false) bool clearColorTheme
});




}
/// @nodoc
class _$TrackerUpdateCopyWithImpl<$Res>
    implements $TrackerUpdateCopyWith<$Res> {
  _$TrackerUpdateCopyWithImpl(this._self, this._then);

  final TrackerUpdate _self;
  final $Res Function(TrackerUpdate) _then;

/// Create a copy of TrackerUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? targetValue = freezed,Object? unitLabel = freezed,Object? unitPosition = freezed,Object? step = freezed,Object? colorTheme = freezed,Object? publishingType = freezed,Object? clearUnitLabel = null,Object? clearColorTheme = null,}) {
  return _then(TrackerUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,targetValue: freezed == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double?,unitLabel: freezed == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String?,unitPosition: freezed == unitPosition ? _self.unitPosition : unitPosition // ignore: cast_nullable_to_non_nullable
as UnitPosition?,step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as double?,colorTheme: freezed == colorTheme ? _self.colorTheme : colorTheme // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,clearUnitLabel: null == clearUnitLabel ? _self.clearUnitLabel : clearUnitLabel // ignore: cast_nullable_to_non_nullable
as bool,clearColorTheme: null == clearColorTheme ? _self.clearColorTheme : clearColorTheme // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerUpdate].
extension TrackerUpdatePatterns on TrackerUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TrackerUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title, @JsonKey(name: 'target_value')  double? targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition? unitPosition,  double? step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearUnitLabel, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearColorTheme)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerUpdate() when $default != null:
return $default(_that.title,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType,_that.clearUnitLabel,_that.clearColorTheme);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title, @JsonKey(name: 'target_value')  double? targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition? unitPosition,  double? step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearUnitLabel, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearColorTheme)  $default,) {final _that = this;
switch (_that) {
case _TrackerUpdate():
return $default(_that.title,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType,_that.clearUnitLabel,_that.clearColorTheme);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title, @JsonKey(name: 'target_value')  double? targetValue, @JsonKey(name: 'unit_label')  String? unitLabel, @JsonKey(name: 'unit_position')  UnitPosition? unitPosition,  double? step, @JsonKey(name: 'color_theme')  String? colorTheme, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearUnitLabel, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearColorTheme)?  $default,) {final _that = this;
switch (_that) {
case _TrackerUpdate() when $default != null:
return $default(_that.title,_that.targetValue,_that.unitLabel,_that.unitPosition,_that.step,_that.colorTheme,_that.publishingType,_that.clearUnitLabel,_that.clearColorTheme);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerUpdate extends TrackerUpdate {
  const _TrackerUpdate({this.title, @JsonKey(name: 'target_value') this.targetValue, @JsonKey(name: 'unit_label') this.unitLabel, @JsonKey(name: 'unit_position') this.unitPosition, this.step, @JsonKey(name: 'color_theme') this.colorTheme, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(includeToJson: false, includeFromJson: false) this.clearUnitLabel = false, @JsonKey(includeToJson: false, includeFromJson: false) this.clearColorTheme = false}): super._();
  factory _TrackerUpdate.fromJson(Map<String, dynamic> json) => _$TrackerUpdateFromJson(json);

@override final  String? title;
@override@JsonKey(name: 'target_value') final  double? targetValue;
@override@JsonKey(name: 'unit_label') final  String? unitLabel;
@override@JsonKey(name: 'unit_position') final  UnitPosition? unitPosition;
@override final  double? step;
@override@JsonKey(name: 'color_theme') final  String? colorTheme;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearUnitLabel;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearColorTheme;

/// Create a copy of TrackerUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerUpdateCopyWith<_TrackerUpdate> get copyWith => __$TrackerUpdateCopyWithImpl<_TrackerUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerUpdate&&(identical(other.title, title) || other.title == title)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.unitPosition, unitPosition) || other.unitPosition == unitPosition)&&(identical(other.step, step) || other.step == step)&&(identical(other.colorTheme, colorTheme) || other.colorTheme == colorTheme)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.clearUnitLabel, clearUnitLabel) || other.clearUnitLabel == clearUnitLabel)&&(identical(other.clearColorTheme, clearColorTheme) || other.clearColorTheme == clearColorTheme));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,targetValue,unitLabel,unitPosition,step,colorTheme,publishingType,clearUnitLabel,clearColorTheme);
}

@override
String toString() {
    return 'TrackerUpdate(title: $title, targetValue: $targetValue, unitLabel: $unitLabel, unitPosition: $unitPosition, step: $step, colorTheme: $colorTheme, publishingType: $publishingType, clearUnitLabel: $clearUnitLabel, clearColorTheme: $clearColorTheme)';
}


}

/// @nodoc
abstract mixin class _$TrackerUpdateCopyWith<$Res> implements $TrackerUpdateCopyWith<$Res> {
  factory _$TrackerUpdateCopyWith(_TrackerUpdate value, $Res Function(_TrackerUpdate) _then) = __$TrackerUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? title,@JsonKey(name: 'target_value') double? targetValue,@JsonKey(name: 'unit_label') String? unitLabel,@JsonKey(name: 'unit_position') UnitPosition? unitPosition, double? step,@JsonKey(name: 'color_theme') String? colorTheme,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(includeToJson: false, includeFromJson: false) bool clearUnitLabel,@JsonKey(includeToJson: false, includeFromJson: false) bool clearColorTheme
});




}
/// @nodoc
class __$TrackerUpdateCopyWithImpl<$Res>
    implements _$TrackerUpdateCopyWith<$Res> {
  __$TrackerUpdateCopyWithImpl(this._self, this._then);

  final _TrackerUpdate _self;
  final $Res Function(_TrackerUpdate) _then;

/// Create a copy of TrackerUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? targetValue = freezed,Object? unitLabel = freezed,Object? unitPosition = freezed,Object? step = freezed,Object? colorTheme = freezed,Object? publishingType = freezed,Object? clearUnitLabel = null,Object? clearColorTheme = null,}) {
  return _then(_TrackerUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,targetValue: freezed == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double?,unitLabel: freezed == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String?,unitPosition: freezed == unitPosition ? _self.unitPosition : unitPosition // ignore: cast_nullable_to_non_nullable
as UnitPosition?,step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as double?,colorTheme: freezed == colorTheme ? _self.colorTheme : colorTheme // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,clearUnitLabel: null == clearUnitLabel ? _self.clearUnitLabel : clearUnitLabel // ignore: cast_nullable_to_non_nullable
as bool,clearColorTheme: null == clearColorTheme ? _self.clearColorTheme : clearColorTheme // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TrackerEntry {

 String get id; double get amount; String? get note;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of TrackerEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerEntryCopyWith<TrackerEntry> get copyWith => _$TrackerEntryCopyWithImpl<TrackerEntry>(this as TrackerEntry, _$identity);

  /// Serializes this TrackerEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerEntry;
  return Object.hash(runtimeType,_this.id,_this.amount,_this.note,_this.createdAt);
}

@override
String toString() {
  final _this = this as TrackerEntry;
  return 'TrackerEntry(id: ${_this.id}, amount: ${_this.amount}, note: ${_this.note}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $TrackerEntryCopyWith<$Res>  {
  factory $TrackerEntryCopyWith(TrackerEntry value, $Res Function(TrackerEntry) _then) = _$TrackerEntryCopyWithImpl;
@useResult
$Res call({
 String id, double amount, String? note,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$TrackerEntryCopyWithImpl<$Res>
    implements $TrackerEntryCopyWith<$Res> {
  _$TrackerEntryCopyWithImpl(this._self, this._then);

  final TrackerEntry _self;
  final $Res Function(TrackerEntry) _then;

/// Create a copy of TrackerEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(TrackerEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerEntry].
extension TrackerEntryPatterns on TrackerEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerEntry value)  $default,){
final _that = this;
switch (_that) {
case _TrackerEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerEntry value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  double amount,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerEntry() when $default != null:
return $default(_that.id,_that.amount,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  double amount,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _TrackerEntry():
return $default(_that.id,_that.amount,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  double amount,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TrackerEntry() when $default != null:
return $default(_that.id,_that.amount,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerEntry implements TrackerEntry {
  const _TrackerEntry({required this.id, required this.amount, this.note, @JsonKey(name: 'created_at') required this.createdAt});
  factory _TrackerEntry.fromJson(Map<String, dynamic> json) => _$TrackerEntryFromJson(json);

@override final  String id;
@override final  double amount;
@override final  String? note;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of TrackerEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerEntryCopyWith<_TrackerEntry> get copyWith => __$TrackerEntryCopyWithImpl<_TrackerEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,amount,note,createdAt);
}

@override
String toString() {
    return 'TrackerEntry(id: $id, amount: $amount, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TrackerEntryCopyWith<$Res> implements $TrackerEntryCopyWith<$Res> {
  factory _$TrackerEntryCopyWith(_TrackerEntry value, $Res Function(_TrackerEntry) _then) = __$TrackerEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, double amount, String? note,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$TrackerEntryCopyWithImpl<$Res>
    implements _$TrackerEntryCopyWith<$Res> {
  __$TrackerEntryCopyWithImpl(this._self, this._then);

  final _TrackerEntry _self;
  final $Res Function(_TrackerEntry) _then;

/// Create a copy of TrackerEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_TrackerEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$TrackerEntryCreate {

 double get amount; String? get note;
/// Create a copy of TrackerEntryCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerEntryCreateCopyWith<TrackerEntryCreate> get copyWith => _$TrackerEntryCreateCopyWithImpl<TrackerEntryCreate>(this as TrackerEntryCreate, _$identity);

  /// Serializes this TrackerEntryCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerEntryCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerEntryCreate&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerEntryCreate;
  return Object.hash(runtimeType,_this.amount,_this.note);
}

@override
String toString() {
  final _this = this as TrackerEntryCreate;
  return 'TrackerEntryCreate(amount: ${_this.amount}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TrackerEntryCreateCopyWith<$Res>  {
  factory $TrackerEntryCreateCopyWith(TrackerEntryCreate value, $Res Function(TrackerEntryCreate) _then) = _$TrackerEntryCreateCopyWithImpl;
@useResult
$Res call({
 double amount, String? note
});




}
/// @nodoc
class _$TrackerEntryCreateCopyWithImpl<$Res>
    implements $TrackerEntryCreateCopyWith<$Res> {
  _$TrackerEntryCreateCopyWithImpl(this._self, this._then);

  final TrackerEntryCreate _self;
  final $Res Function(TrackerEntryCreate) _then;

/// Create a copy of TrackerEntryCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? note = freezed,}) {
  return _then(TrackerEntryCreate(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerEntryCreate].
extension TrackerEntryCreatePatterns on TrackerEntryCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerEntryCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerEntryCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerEntryCreate value)  $default,){
final _that = this;
switch (_that) {
case _TrackerEntryCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerEntryCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerEntryCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double amount,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerEntryCreate() when $default != null:
return $default(_that.amount,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double amount,  String? note)  $default,) {final _that = this;
switch (_that) {
case _TrackerEntryCreate():
return $default(_that.amount,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double amount,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _TrackerEntryCreate() when $default != null:
return $default(_that.amount,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerEntryCreate implements TrackerEntryCreate {
  const _TrackerEntryCreate({required this.amount, this.note});
  factory _TrackerEntryCreate.fromJson(Map<String, dynamic> json) => _$TrackerEntryCreateFromJson(json);

@override final  double amount;
@override final  String? note;

/// Create a copy of TrackerEntryCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerEntryCreateCopyWith<_TrackerEntryCreate> get copyWith => __$TrackerEntryCreateCopyWithImpl<_TrackerEntryCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerEntryCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerEntryCreate&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,note);
}

@override
String toString() {
    return 'TrackerEntryCreate(amount: $amount, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TrackerEntryCreateCopyWith<$Res> implements $TrackerEntryCreateCopyWith<$Res> {
  factory _$TrackerEntryCreateCopyWith(_TrackerEntryCreate value, $Res Function(_TrackerEntryCreate) _then) = __$TrackerEntryCreateCopyWithImpl;
@override @useResult
$Res call({
 double amount, String? note
});




}
/// @nodoc
class __$TrackerEntryCreateCopyWithImpl<$Res>
    implements _$TrackerEntryCreateCopyWith<$Res> {
  __$TrackerEntryCreateCopyWithImpl(this._self, this._then);

  final _TrackerEntryCreate _self;
  final $Res Function(_TrackerEntryCreate) _then;

/// Create a copy of TrackerEntryCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? note = freezed,}) {
  return _then(_TrackerEntryCreate(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TrackerValueSet {

 double get value; String? get note;
/// Create a copy of TrackerValueSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackerValueSetCopyWith<TrackerValueSet> get copyWith => _$TrackerValueSetCopyWithImpl<TrackerValueSet>(this as TrackerValueSet, _$identity);

  /// Serializes this TrackerValueSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackerValueSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackerValueSet&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackerValueSet;
  return Object.hash(runtimeType,_this.value,_this.note);
}

@override
String toString() {
  final _this = this as TrackerValueSet;
  return 'TrackerValueSet(value: ${_this.value}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TrackerValueSetCopyWith<$Res>  {
  factory $TrackerValueSetCopyWith(TrackerValueSet value, $Res Function(TrackerValueSet) _then) = _$TrackerValueSetCopyWithImpl;
@useResult
$Res call({
 double value, String? note
});




}
/// @nodoc
class _$TrackerValueSetCopyWithImpl<$Res>
    implements $TrackerValueSetCopyWith<$Res> {
  _$TrackerValueSetCopyWithImpl(this._self, this._then);

  final TrackerValueSet _self;
  final $Res Function(TrackerValueSet) _then;

/// Create a copy of TrackerValueSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? note = freezed,}) {
  return _then(TrackerValueSet(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackerValueSet].
extension TrackerValueSetPatterns on TrackerValueSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackerValueSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackerValueSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackerValueSet value)  $default,){
final _that = this;
switch (_that) {
case _TrackerValueSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackerValueSet value)?  $default,){
final _that = this;
switch (_that) {
case _TrackerValueSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackerValueSet() when $default != null:
return $default(_that.value,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  String? note)  $default,) {final _that = this;
switch (_that) {
case _TrackerValueSet():
return $default(_that.value,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _TrackerValueSet() when $default != null:
return $default(_that.value,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackerValueSet implements TrackerValueSet {
  const _TrackerValueSet({required this.value, this.note});
  factory _TrackerValueSet.fromJson(Map<String, dynamic> json) => _$TrackerValueSetFromJson(json);

@override final  double value;
@override final  String? note;

/// Create a copy of TrackerValueSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackerValueSetCopyWith<_TrackerValueSet> get copyWith => __$TrackerValueSetCopyWithImpl<_TrackerValueSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackerValueSetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackerValueSet&&(identical(other.value, value) || other.value == value)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,note);
}

@override
String toString() {
    return 'TrackerValueSet(value: $value, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TrackerValueSetCopyWith<$Res> implements $TrackerValueSetCopyWith<$Res> {
  factory _$TrackerValueSetCopyWith(_TrackerValueSet value, $Res Function(_TrackerValueSet) _then) = __$TrackerValueSetCopyWithImpl;
@override @useResult
$Res call({
 double value, String? note
});




}
/// @nodoc
class __$TrackerValueSetCopyWithImpl<$Res>
    implements _$TrackerValueSetCopyWith<$Res> {
  __$TrackerValueSetCopyWithImpl(this._self, this._then);

  final _TrackerValueSet _self;
  final $Res Function(_TrackerValueSet) _then;

/// Create a copy of TrackerValueSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? note = freezed,}) {
  return _then(_TrackerValueSet(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
