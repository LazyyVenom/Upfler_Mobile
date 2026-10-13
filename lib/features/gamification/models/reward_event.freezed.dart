// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reward_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RewardEvent {

@JsonKey(name: 'source_type') String get sourceType;@JsonKey(name: 'source_id') String get sourceId; int get xp; int get treats;@JsonKey(name: 'pet_xp') int get petXp;@JsonKey(name: 'chest_tier') String? get chestTier;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of RewardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardEventCopyWith<RewardEvent> get copyWith => _$RewardEventCopyWithImpl<RewardEvent>(this as RewardEvent, _$identity);

  /// Serializes this RewardEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RewardEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardEvent&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&(identical(other.treats, _this.treats) || other.treats == _this.treats)&&(identical(other.petXp, _this.petXp) || other.petXp == _this.petXp)&&(identical(other.chestTier, _this.chestTier) || other.chestTier == _this.chestTier)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RewardEvent;
  return Object.hash(runtimeType,_this.sourceType,_this.sourceId,_this.xp,_this.treats,_this.petXp,_this.chestTier,_this.createdAt);
}

@override
String toString() {
  final _this = this as RewardEvent;
  return 'RewardEvent(sourceType: ${_this.sourceType}, sourceId: ${_this.sourceId}, xp: ${_this.xp}, treats: ${_this.treats}, petXp: ${_this.petXp}, chestTier: ${_this.chestTier}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $RewardEventCopyWith<$Res>  {
  factory $RewardEventCopyWith(RewardEvent value, $Res Function(RewardEvent) _then) = _$RewardEventCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'source_type') String sourceType,@JsonKey(name: 'source_id') String sourceId, int xp, int treats,@JsonKey(name: 'pet_xp') int petXp,@JsonKey(name: 'chest_tier') String? chestTier,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$RewardEventCopyWithImpl<$Res>
    implements $RewardEventCopyWith<$Res> {
  _$RewardEventCopyWithImpl(this._self, this._then);

  final RewardEvent _self;
  final $Res Function(RewardEvent) _then;

/// Create a copy of RewardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceType = null,Object? sourceId = null,Object? xp = null,Object? treats = null,Object? petXp = null,Object? chestTier = freezed,Object? createdAt = null,}) {
  return _then(RewardEvent(
sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,petXp: null == petXp ? _self.petXp : petXp // ignore: cast_nullable_to_non_nullable
as int,chestTier: freezed == chestTier ? _self.chestTier : chestTier // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardEvent].
extension RewardEventPatterns on RewardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardEvent value)  $default,){
final _that = this;
switch (_that) {
case _RewardEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardEvent value)?  $default,){
final _that = this;
switch (_that) {
case _RewardEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'source_type')  String sourceType, @JsonKey(name: 'source_id')  String sourceId,  int xp,  int treats, @JsonKey(name: 'pet_xp')  int petXp, @JsonKey(name: 'chest_tier')  String? chestTier, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardEvent() when $default != null:
return $default(_that.sourceType,_that.sourceId,_that.xp,_that.treats,_that.petXp,_that.chestTier,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'source_type')  String sourceType, @JsonKey(name: 'source_id')  String sourceId,  int xp,  int treats, @JsonKey(name: 'pet_xp')  int petXp, @JsonKey(name: 'chest_tier')  String? chestTier, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _RewardEvent():
return $default(_that.sourceType,_that.sourceId,_that.xp,_that.treats,_that.petXp,_that.chestTier,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'source_type')  String sourceType, @JsonKey(name: 'source_id')  String sourceId,  int xp,  int treats, @JsonKey(name: 'pet_xp')  int petXp, @JsonKey(name: 'chest_tier')  String? chestTier, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RewardEvent() when $default != null:
return $default(_that.sourceType,_that.sourceId,_that.xp,_that.treats,_that.petXp,_that.chestTier,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardEvent implements RewardEvent {
  const _RewardEvent({@JsonKey(name: 'source_type') required this.sourceType, @JsonKey(name: 'source_id') required this.sourceId, required this.xp, required this.treats, @JsonKey(name: 'pet_xp') required this.petXp, @JsonKey(name: 'chest_tier') this.chestTier, @JsonKey(name: 'created_at') required this.createdAt});
  factory _RewardEvent.fromJson(Map<String, dynamic> json) => _$RewardEventFromJson(json);

@override@JsonKey(name: 'source_type') final  String sourceType;
@override@JsonKey(name: 'source_id') final  String sourceId;
@override final  int xp;
@override final  int treats;
@override@JsonKey(name: 'pet_xp') final  int petXp;
@override@JsonKey(name: 'chest_tier') final  String? chestTier;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of RewardEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardEventCopyWith<_RewardEvent> get copyWith => __$RewardEventCopyWithImpl<_RewardEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardEvent&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.xp, xp) || other.xp == xp)&&(identical(other.treats, treats) || other.treats == treats)&&(identical(other.petXp, petXp) || other.petXp == petXp)&&(identical(other.chestTier, chestTier) || other.chestTier == chestTier)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceType,sourceId,xp,treats,petXp,chestTier,createdAt);
}

@override
String toString() {
    return 'RewardEvent(sourceType: $sourceType, sourceId: $sourceId, xp: $xp, treats: $treats, petXp: $petXp, chestTier: $chestTier, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RewardEventCopyWith<$Res> implements $RewardEventCopyWith<$Res> {
  factory _$RewardEventCopyWith(_RewardEvent value, $Res Function(_RewardEvent) _then) = __$RewardEventCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'source_type') String sourceType,@JsonKey(name: 'source_id') String sourceId, int xp, int treats,@JsonKey(name: 'pet_xp') int petXp,@JsonKey(name: 'chest_tier') String? chestTier,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$RewardEventCopyWithImpl<$Res>
    implements _$RewardEventCopyWith<$Res> {
  __$RewardEventCopyWithImpl(this._self, this._then);

  final _RewardEvent _self;
  final $Res Function(_RewardEvent) _then;

/// Create a copy of RewardEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceType = null,Object? sourceId = null,Object? xp = null,Object? treats = null,Object? petXp = null,Object? chestTier = freezed,Object? createdAt = null,}) {
  return _then(_RewardEvent(
sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,treats: null == treats ? _self.treats : treats // ignore: cast_nullable_to_non_nullable
as int,petXp: null == petXp ? _self.petXp : petXp // ignore: cast_nullable_to_non_nullable
as int,chestTier: freezed == chestTier ? _self.chestTier : chestTier // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
