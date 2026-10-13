// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take_habit_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TakeHabitRequest {

@JsonKey(name: 'template_id') String get templateId;@JsonKey(name: 'target_value') double get targetValue;@JsonKey(name: 'target_type') TargetType get targetType;@JsonKey(name: 'publishing_type') PublishingType get publishingType;
/// Create a copy of TakeHabitRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakeHabitRequestCopyWith<TakeHabitRequest> get copyWith => _$TakeHabitRequestCopyWithImpl<TakeHabitRequest>(this as TakeHabitRequest, _$identity);

  /// Serializes this TakeHabitRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TakeHabitRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TakeHabitRequest&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.targetType, _this.targetType) || other.targetType == _this.targetType)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TakeHabitRequest;
  return Object.hash(runtimeType,_this.templateId,_this.targetValue,_this.targetType,_this.publishingType);
}

@override
String toString() {
  final _this = this as TakeHabitRequest;
  return 'TakeHabitRequest(templateId: ${_this.templateId}, targetValue: ${_this.targetValue}, targetType: ${_this.targetType}, publishingType: ${_this.publishingType})';
}


}

/// @nodoc
abstract mixin class $TakeHabitRequestCopyWith<$Res>  {
  factory $TakeHabitRequestCopyWith(TakeHabitRequest value, $Res Function(TakeHabitRequest) _then) = _$TakeHabitRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'template_id') String templateId,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'target_type') TargetType targetType,@JsonKey(name: 'publishing_type') PublishingType publishingType
});




}
/// @nodoc
class _$TakeHabitRequestCopyWithImpl<$Res>
    implements $TakeHabitRequestCopyWith<$Res> {
  _$TakeHabitRequestCopyWithImpl(this._self, this._then);

  final TakeHabitRequest _self;
  final $Res Function(TakeHabitRequest) _then;

/// Create a copy of TakeHabitRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templateId = null,Object? targetValue = null,Object? targetType = null,Object? publishingType = null,}) {
  return _then(TakeHabitRequest(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,
  ));
}

}


/// Adds pattern-matching-related methods to [TakeHabitRequest].
extension TakeHabitRequestPatterns on TakeHabitRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TakeHabitRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TakeHabitRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TakeHabitRequest value)  $default,){
final _that = this;
switch (_that) {
case _TakeHabitRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TakeHabitRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TakeHabitRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'publishing_type')  PublishingType publishingType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TakeHabitRequest() when $default != null:
return $default(_that.templateId,_that.targetValue,_that.targetType,_that.publishingType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'template_id')  String templateId, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'publishing_type')  PublishingType publishingType)  $default,) {final _that = this;
switch (_that) {
case _TakeHabitRequest():
return $default(_that.templateId,_that.targetValue,_that.targetType,_that.publishingType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'template_id')  String templateId, @JsonKey(name: 'target_value')  double targetValue, @JsonKey(name: 'target_type')  TargetType targetType, @JsonKey(name: 'publishing_type')  PublishingType publishingType)?  $default,) {final _that = this;
switch (_that) {
case _TakeHabitRequest() when $default != null:
return $default(_that.templateId,_that.targetValue,_that.targetType,_that.publishingType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TakeHabitRequest implements TakeHabitRequest {
  const _TakeHabitRequest({@JsonKey(name: 'template_id') required this.templateId, @JsonKey(name: 'target_value') required this.targetValue, @JsonKey(name: 'target_type') this.targetType = TargetType.daily, @JsonKey(name: 'publishing_type') this.publishingType = PublishingType.public});
  factory _TakeHabitRequest.fromJson(Map<String, dynamic> json) => _$TakeHabitRequestFromJson(json);

@override@JsonKey(name: 'template_id') final  String templateId;
@override@JsonKey(name: 'target_value') final  double targetValue;
@override@JsonKey(name: 'target_type') final  TargetType targetType;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;

/// Create a copy of TakeHabitRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TakeHabitRequestCopyWith<_TakeHabitRequest> get copyWith => __$TakeHabitRequestCopyWithImpl<_TakeHabitRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TakeHabitRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TakeHabitRequest&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,templateId,targetValue,targetType,publishingType);
}

@override
String toString() {
    return 'TakeHabitRequest(templateId: $templateId, targetValue: $targetValue, targetType: $targetType, publishingType: $publishingType)';
}


}

/// @nodoc
abstract mixin class _$TakeHabitRequestCopyWith<$Res> implements $TakeHabitRequestCopyWith<$Res> {
  factory _$TakeHabitRequestCopyWith(_TakeHabitRequest value, $Res Function(_TakeHabitRequest) _then) = __$TakeHabitRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'template_id') String templateId,@JsonKey(name: 'target_value') double targetValue,@JsonKey(name: 'target_type') TargetType targetType,@JsonKey(name: 'publishing_type') PublishingType publishingType
});




}
/// @nodoc
class __$TakeHabitRequestCopyWithImpl<$Res>
    implements _$TakeHabitRequestCopyWith<$Res> {
  __$TakeHabitRequestCopyWithImpl(this._self, this._then);

  final _TakeHabitRequest _self;
  final $Res Function(_TakeHabitRequest) _then;

/// Create a copy of TakeHabitRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templateId = null,Object? targetValue = null,Object? targetType = null,Object? publishingType = null,}) {
  return _then(_TakeHabitRequest(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as double,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as TargetType,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,
  ));
}


}

// dart format on
