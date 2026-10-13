// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_drop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardDrop {

@JsonKey(name: 'card_id') String get cardId; int get count;@JsonKey(name: 'is_new_unlock') bool get isNewUnlock;
/// Create a copy of CardDrop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardDropCopyWith<CardDrop> get copyWith => _$CardDropCopyWithImpl<CardDrop>(this as CardDrop, _$identity);

  /// Serializes this CardDrop to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CardDrop;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardDrop&&(identical(other.cardId, _this.cardId) || other.cardId == _this.cardId)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.isNewUnlock, _this.isNewUnlock) || other.isNewUnlock == _this.isNewUnlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CardDrop;
  return Object.hash(runtimeType,_this.cardId,_this.count,_this.isNewUnlock);
}

@override
String toString() {
  final _this = this as CardDrop;
  return 'CardDrop(cardId: ${_this.cardId}, count: ${_this.count}, isNewUnlock: ${_this.isNewUnlock})';
}


}

/// @nodoc
abstract mixin class $CardDropCopyWith<$Res>  {
  factory $CardDropCopyWith(CardDrop value, $Res Function(CardDrop) _then) = _$CardDropCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'card_id') String cardId, int count,@JsonKey(name: 'is_new_unlock') bool isNewUnlock
});




}
/// @nodoc
class _$CardDropCopyWithImpl<$Res>
    implements $CardDropCopyWith<$Res> {
  _$CardDropCopyWithImpl(this._self, this._then);

  final CardDrop _self;
  final $Res Function(CardDrop) _then;

/// Create a copy of CardDrop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardId = null,Object? count = null,Object? isNewUnlock = null,}) {
  return _then(CardDrop(
cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,isNewUnlock: null == isNewUnlock ? _self.isNewUnlock : isNewUnlock // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CardDrop].
extension CardDropPatterns on CardDrop {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardDrop value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardDrop() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardDrop value)  $default,){
final _that = this;
switch (_that) {
case _CardDrop():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardDrop value)?  $default,){
final _that = this;
switch (_that) {
case _CardDrop() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'card_id')  String cardId,  int count, @JsonKey(name: 'is_new_unlock')  bool isNewUnlock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardDrop() when $default != null:
return $default(_that.cardId,_that.count,_that.isNewUnlock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'card_id')  String cardId,  int count, @JsonKey(name: 'is_new_unlock')  bool isNewUnlock)  $default,) {final _that = this;
switch (_that) {
case _CardDrop():
return $default(_that.cardId,_that.count,_that.isNewUnlock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'card_id')  String cardId,  int count, @JsonKey(name: 'is_new_unlock')  bool isNewUnlock)?  $default,) {final _that = this;
switch (_that) {
case _CardDrop() when $default != null:
return $default(_that.cardId,_that.count,_that.isNewUnlock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardDrop implements CardDrop {
  const _CardDrop({@JsonKey(name: 'card_id') required this.cardId, required this.count, @JsonKey(name: 'is_new_unlock') required this.isNewUnlock});
  factory _CardDrop.fromJson(Map<String, dynamic> json) => _$CardDropFromJson(json);

@override@JsonKey(name: 'card_id') final  String cardId;
@override final  int count;
@override@JsonKey(name: 'is_new_unlock') final  bool isNewUnlock;

/// Create a copy of CardDrop
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardDropCopyWith<_CardDrop> get copyWith => __$CardDropCopyWithImpl<_CardDrop>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardDropToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardDrop&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.count, count) || other.count == count)&&(identical(other.isNewUnlock, isNewUnlock) || other.isNewUnlock == isNewUnlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cardId,count,isNewUnlock);
}

@override
String toString() {
    return 'CardDrop(cardId: $cardId, count: $count, isNewUnlock: $isNewUnlock)';
}


}

/// @nodoc
abstract mixin class _$CardDropCopyWith<$Res> implements $CardDropCopyWith<$Res> {
  factory _$CardDropCopyWith(_CardDrop value, $Res Function(_CardDrop) _then) = __$CardDropCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'card_id') String cardId, int count,@JsonKey(name: 'is_new_unlock') bool isNewUnlock
});




}
/// @nodoc
class __$CardDropCopyWithImpl<$Res>
    implements _$CardDropCopyWith<$Res> {
  __$CardDropCopyWithImpl(this._self, this._then);

  final _CardDrop _self;
  final $Res Function(_CardDrop) _then;

/// Create a copy of CardDrop
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardId = null,Object? count = null,Object? isNewUnlock = null,}) {
  return _then(_CardDrop(
cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,isNewUnlock: null == isNewUnlock ? _self.isNewUnlock : isNewUnlock // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
