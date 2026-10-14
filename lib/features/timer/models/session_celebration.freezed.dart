// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_celebration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionCelebration {

 String get habitName; String get formattedAmount; RewardSummary? get rewards;
/// Create a copy of SessionCelebration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCelebrationCopyWith<SessionCelebration> get copyWith => _$SessionCelebrationCopyWithImpl<SessionCelebration>(this as SessionCelebration, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionCelebration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCelebration&&(identical(other.habitName, _this.habitName) || other.habitName == _this.habitName)&&(identical(other.formattedAmount, _this.formattedAmount) || other.formattedAmount == _this.formattedAmount)&&(identical(other.rewards, _this.rewards) || other.rewards == _this.rewards));
}


@override
int get hashCode {
  final _this = this as SessionCelebration;
  return Object.hash(runtimeType,_this.habitName,_this.formattedAmount,_this.rewards);
}

@override
String toString() {
  final _this = this as SessionCelebration;
  return 'SessionCelebration(habitName: ${_this.habitName}, formattedAmount: ${_this.formattedAmount}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $SessionCelebrationCopyWith<$Res>  {
  factory $SessionCelebrationCopyWith(SessionCelebration value, $Res Function(SessionCelebration) _then) = _$SessionCelebrationCopyWithImpl;
@useResult
$Res call({
 String habitName, String formattedAmount, RewardSummary? rewards
});


$RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class _$SessionCelebrationCopyWithImpl<$Res>
    implements $SessionCelebrationCopyWith<$Res> {
  _$SessionCelebrationCopyWithImpl(this._self, this._then);

  final SessionCelebration _self;
  final $Res Function(SessionCelebration) _then;

/// Create a copy of SessionCelebration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitName = null,Object? formattedAmount = null,Object? rewards = freezed,}) {
  return _then(SessionCelebration(
habitName: null == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String,formattedAmount: null == formattedAmount ? _self.formattedAmount : formattedAmount // ignore: cast_nullable_to_non_nullable
as String,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}
/// Create a copy of SessionCelebration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardSummaryCopyWith<$Res>? get rewards {
    if (_self.rewards == null) {
    return null;
  }

  return $RewardSummaryCopyWith<$Res>(_self.rewards!, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionCelebration].
extension SessionCelebrationPatterns on SessionCelebration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionCelebration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionCelebration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionCelebration value)  $default,){
final _that = this;
switch (_that) {
case _SessionCelebration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionCelebration value)?  $default,){
final _that = this;
switch (_that) {
case _SessionCelebration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String habitName,  String formattedAmount,  RewardSummary? rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionCelebration() when $default != null:
return $default(_that.habitName,_that.formattedAmount,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String habitName,  String formattedAmount,  RewardSummary? rewards)  $default,) {final _that = this;
switch (_that) {
case _SessionCelebration():
return $default(_that.habitName,_that.formattedAmount,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String habitName,  String formattedAmount,  RewardSummary? rewards)?  $default,) {final _that = this;
switch (_that) {
case _SessionCelebration() when $default != null:
return $default(_that.habitName,_that.formattedAmount,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc


class _SessionCelebration implements SessionCelebration {
  const _SessionCelebration({required this.habitName, required this.formattedAmount, this.rewards});
  

@override final  String habitName;
@override final  String formattedAmount;
@override final  RewardSummary? rewards;

/// Create a copy of SessionCelebration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCelebrationCopyWith<_SessionCelebration> get copyWith => __$SessionCelebrationCopyWithImpl<_SessionCelebration>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionCelebration&&(identical(other.habitName, habitName) || other.habitName == habitName)&&(identical(other.formattedAmount, formattedAmount) || other.formattedAmount == formattedAmount)&&(identical(other.rewards, rewards) || other.rewards == rewards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,habitName,formattedAmount,rewards);
}

@override
String toString() {
    return 'SessionCelebration(habitName: $habitName, formattedAmount: $formattedAmount, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$SessionCelebrationCopyWith<$Res> implements $SessionCelebrationCopyWith<$Res> {
  factory _$SessionCelebrationCopyWith(_SessionCelebration value, $Res Function(_SessionCelebration) _then) = __$SessionCelebrationCopyWithImpl;
@override @useResult
$Res call({
 String habitName, String formattedAmount, RewardSummary? rewards
});


@override $RewardSummaryCopyWith<$Res>? get rewards;

}
/// @nodoc
class __$SessionCelebrationCopyWithImpl<$Res>
    implements _$SessionCelebrationCopyWith<$Res> {
  __$SessionCelebrationCopyWithImpl(this._self, this._then);

  final _SessionCelebration _self;
  final $Res Function(_SessionCelebration) _then;

/// Create a copy of SessionCelebration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitName = null,Object? formattedAmount = null,Object? rewards = freezed,}) {
  return _then(_SessionCelebration(
habitName: null == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String,formattedAmount: null == formattedAmount ? _self.formattedAmount : formattedAmount // ignore: cast_nullable_to_non_nullable
as String,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as RewardSummary?,
  ));
}

/// Create a copy of SessionCelebration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardSummaryCopyWith<$Res>? get rewards {
    if (_self.rewards == null) {
    return null;
  }

  return $RewardSummaryCopyWith<$Res>(_self.rewards!, (value) {
    return _then(_self.copyWith(rewards: value));
  });
}
}

// dart format on
