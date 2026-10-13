// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'treasure_me.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TreasureMe {

@JsonKey(name: 'chest_counts') Map<String, int> get chestCounts;@JsonKey(name: 'card_counts') Map<String, int> get cardCounts;@JsonKey(name: 'unlocked_card_ids') List<String> get unlockedCardIds; TreasureStats get stats;@JsonKey(name: 'can_claim_daily') bool get canClaimDaily;
/// Create a copy of TreasureMe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasureMeCopyWith<TreasureMe> get copyWith => _$TreasureMeCopyWithImpl<TreasureMe>(this as TreasureMe, _$identity);

  /// Serializes this TreasureMe to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TreasureMe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasureMe&&const DeepCollectionEquality().equals(other.chestCounts, _this.chestCounts)&&const DeepCollectionEquality().equals(other.cardCounts, _this.cardCounts)&&const DeepCollectionEquality().equals(other.unlockedCardIds, _this.unlockedCardIds)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&(identical(other.canClaimDaily, _this.canClaimDaily) || other.canClaimDaily == _this.canClaimDaily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TreasureMe;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chestCounts),const DeepCollectionEquality().hash(_this.cardCounts),const DeepCollectionEquality().hash(_this.unlockedCardIds),_this.stats,_this.canClaimDaily);
}

@override
String toString() {
  final _this = this as TreasureMe;
  return 'TreasureMe(chestCounts: ${_this.chestCounts}, cardCounts: ${_this.cardCounts}, unlockedCardIds: ${_this.unlockedCardIds}, stats: ${_this.stats}, canClaimDaily: ${_this.canClaimDaily})';
}


}

/// @nodoc
abstract mixin class $TreasureMeCopyWith<$Res>  {
  factory $TreasureMeCopyWith(TreasureMe value, $Res Function(TreasureMe) _then) = _$TreasureMeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'chest_counts') Map<String, int> chestCounts,@JsonKey(name: 'card_counts') Map<String, int> cardCounts,@JsonKey(name: 'unlocked_card_ids') List<String> unlockedCardIds, TreasureStats stats,@JsonKey(name: 'can_claim_daily') bool canClaimDaily
});


$TreasureStatsCopyWith<$Res> get stats;

}
/// @nodoc
class _$TreasureMeCopyWithImpl<$Res>
    implements $TreasureMeCopyWith<$Res> {
  _$TreasureMeCopyWithImpl(this._self, this._then);

  final TreasureMe _self;
  final $Res Function(TreasureMe) _then;

/// Create a copy of TreasureMe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chestCounts = null,Object? cardCounts = null,Object? unlockedCardIds = null,Object? stats = null,Object? canClaimDaily = null,}) {
  return _then(TreasureMe(
chestCounts: null == chestCounts ? _self.chestCounts : chestCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,cardCounts: null == cardCounts ? _self.cardCounts : cardCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,unlockedCardIds: null == unlockedCardIds ? _self.unlockedCardIds : unlockedCardIds // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as TreasureStats,canClaimDaily: null == canClaimDaily ? _self.canClaimDaily : canClaimDaily // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TreasureMe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TreasureStatsCopyWith<$Res> get stats {
  
  return $TreasureStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [TreasureMe].
extension TreasureMePatterns on TreasureMe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasureMe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasureMe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasureMe value)  $default,){
final _that = this;
switch (_that) {
case _TreasureMe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasureMe value)?  $default,){
final _that = this;
switch (_that) {
case _TreasureMe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'chest_counts')  Map<String, int> chestCounts, @JsonKey(name: 'card_counts')  Map<String, int> cardCounts, @JsonKey(name: 'unlocked_card_ids')  List<String> unlockedCardIds,  TreasureStats stats, @JsonKey(name: 'can_claim_daily')  bool canClaimDaily)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasureMe() when $default != null:
return $default(_that.chestCounts,_that.cardCounts,_that.unlockedCardIds,_that.stats,_that.canClaimDaily);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'chest_counts')  Map<String, int> chestCounts, @JsonKey(name: 'card_counts')  Map<String, int> cardCounts, @JsonKey(name: 'unlocked_card_ids')  List<String> unlockedCardIds,  TreasureStats stats, @JsonKey(name: 'can_claim_daily')  bool canClaimDaily)  $default,) {final _that = this;
switch (_that) {
case _TreasureMe():
return $default(_that.chestCounts,_that.cardCounts,_that.unlockedCardIds,_that.stats,_that.canClaimDaily);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'chest_counts')  Map<String, int> chestCounts, @JsonKey(name: 'card_counts')  Map<String, int> cardCounts, @JsonKey(name: 'unlocked_card_ids')  List<String> unlockedCardIds,  TreasureStats stats, @JsonKey(name: 'can_claim_daily')  bool canClaimDaily)?  $default,) {final _that = this;
switch (_that) {
case _TreasureMe() when $default != null:
return $default(_that.chestCounts,_that.cardCounts,_that.unlockedCardIds,_that.stats,_that.canClaimDaily);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TreasureMe implements TreasureMe {
  const _TreasureMe({@JsonKey(name: 'chest_counts') required  Map<String, int> chestCounts, @JsonKey(name: 'card_counts') required  Map<String, int> cardCounts, @JsonKey(name: 'unlocked_card_ids') required  List<String> unlockedCardIds, required this.stats, @JsonKey(name: 'can_claim_daily') required this.canClaimDaily}): _chestCounts = chestCounts,_cardCounts = cardCounts,_unlockedCardIds = unlockedCardIds;
  factory _TreasureMe.fromJson(Map<String, dynamic> json) => _$TreasureMeFromJson(json);

 final  Map<String, int> _chestCounts;
@override@JsonKey(name: 'chest_counts') Map<String, int> get chestCounts {
  if (_chestCounts is EqualUnmodifiableMapView) return _chestCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chestCounts);
}

 final  Map<String, int> _cardCounts;
@override@JsonKey(name: 'card_counts') Map<String, int> get cardCounts {
  if (_cardCounts is EqualUnmodifiableMapView) return _cardCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_cardCounts);
}

 final  List<String> _unlockedCardIds;
@override@JsonKey(name: 'unlocked_card_ids') List<String> get unlockedCardIds {
  if (_unlockedCardIds is EqualUnmodifiableListView) return _unlockedCardIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unlockedCardIds);
}

@override final  TreasureStats stats;
@override@JsonKey(name: 'can_claim_daily') final  bool canClaimDaily;

/// Create a copy of TreasureMe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasureMeCopyWith<_TreasureMe> get copyWith => __$TreasureMeCopyWithImpl<_TreasureMe>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasureMeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasureMe&&const DeepCollectionEquality().equals(other.chestCounts, _chestCounts)&&const DeepCollectionEquality().equals(other.cardCounts, _cardCounts)&&const DeepCollectionEquality().equals(other.unlockedCardIds, _unlockedCardIds)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.canClaimDaily, canClaimDaily) || other.canClaimDaily == canClaimDaily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chestCounts),const DeepCollectionEquality().hash(_cardCounts),const DeepCollectionEquality().hash(_unlockedCardIds),stats,canClaimDaily);
}

@override
String toString() {
    return 'TreasureMe(chestCounts: $chestCounts, cardCounts: $cardCounts, unlockedCardIds: $unlockedCardIds, stats: $stats, canClaimDaily: $canClaimDaily)';
}


}

/// @nodoc
abstract mixin class _$TreasureMeCopyWith<$Res> implements $TreasureMeCopyWith<$Res> {
  factory _$TreasureMeCopyWith(_TreasureMe value, $Res Function(_TreasureMe) _then) = __$TreasureMeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'chest_counts') Map<String, int> chestCounts,@JsonKey(name: 'card_counts') Map<String, int> cardCounts,@JsonKey(name: 'unlocked_card_ids') List<String> unlockedCardIds, TreasureStats stats,@JsonKey(name: 'can_claim_daily') bool canClaimDaily
});


@override $TreasureStatsCopyWith<$Res> get stats;

}
/// @nodoc
class __$TreasureMeCopyWithImpl<$Res>
    implements _$TreasureMeCopyWith<$Res> {
  __$TreasureMeCopyWithImpl(this._self, this._then);

  final _TreasureMe _self;
  final $Res Function(_TreasureMe) _then;

/// Create a copy of TreasureMe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chestCounts = null,Object? cardCounts = null,Object? unlockedCardIds = null,Object? stats = null,Object? canClaimDaily = null,}) {
  return _then(_TreasureMe(
chestCounts: null == chestCounts ? _self._chestCounts : chestCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,cardCounts: null == cardCounts ? _self._cardCounts : cardCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,unlockedCardIds: null == unlockedCardIds ? _self._unlockedCardIds : unlockedCardIds // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as TreasureStats,canClaimDaily: null == canClaimDaily ? _self.canClaimDaily : canClaimDaily // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TreasureMe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TreasureStatsCopyWith<$Res> get stats {
  
  return $TreasureStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// @nodoc
mixin _$TreasureStats {

@JsonKey(name: 'total_chests_opened') int get totalChestsOpened;@JsonKey(name: 'total_cards_collected') int get totalCardsCollected;
/// Create a copy of TreasureStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasureStatsCopyWith<TreasureStats> get copyWith => _$TreasureStatsCopyWithImpl<TreasureStats>(this as TreasureStats, _$identity);

  /// Serializes this TreasureStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TreasureStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasureStats&&(identical(other.totalChestsOpened, _this.totalChestsOpened) || other.totalChestsOpened == _this.totalChestsOpened)&&(identical(other.totalCardsCollected, _this.totalCardsCollected) || other.totalCardsCollected == _this.totalCardsCollected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TreasureStats;
  return Object.hash(runtimeType,_this.totalChestsOpened,_this.totalCardsCollected);
}

@override
String toString() {
  final _this = this as TreasureStats;
  return 'TreasureStats(totalChestsOpened: ${_this.totalChestsOpened}, totalCardsCollected: ${_this.totalCardsCollected})';
}


}

/// @nodoc
abstract mixin class $TreasureStatsCopyWith<$Res>  {
  factory $TreasureStatsCopyWith(TreasureStats value, $Res Function(TreasureStats) _then) = _$TreasureStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_chests_opened') int totalChestsOpened,@JsonKey(name: 'total_cards_collected') int totalCardsCollected
});




}
/// @nodoc
class _$TreasureStatsCopyWithImpl<$Res>
    implements $TreasureStatsCopyWith<$Res> {
  _$TreasureStatsCopyWithImpl(this._self, this._then);

  final TreasureStats _self;
  final $Res Function(TreasureStats) _then;

/// Create a copy of TreasureStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalChestsOpened = null,Object? totalCardsCollected = null,}) {
  return _then(TreasureStats(
totalChestsOpened: null == totalChestsOpened ? _self.totalChestsOpened : totalChestsOpened // ignore: cast_nullable_to_non_nullable
as int,totalCardsCollected: null == totalCardsCollected ? _self.totalCardsCollected : totalCardsCollected // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TreasureStats].
extension TreasureStatsPatterns on TreasureStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasureStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasureStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasureStats value)  $default,){
final _that = this;
switch (_that) {
case _TreasureStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasureStats value)?  $default,){
final _that = this;
switch (_that) {
case _TreasureStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_chests_opened')  int totalChestsOpened, @JsonKey(name: 'total_cards_collected')  int totalCardsCollected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasureStats() when $default != null:
return $default(_that.totalChestsOpened,_that.totalCardsCollected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_chests_opened')  int totalChestsOpened, @JsonKey(name: 'total_cards_collected')  int totalCardsCollected)  $default,) {final _that = this;
switch (_that) {
case _TreasureStats():
return $default(_that.totalChestsOpened,_that.totalCardsCollected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_chests_opened')  int totalChestsOpened, @JsonKey(name: 'total_cards_collected')  int totalCardsCollected)?  $default,) {final _that = this;
switch (_that) {
case _TreasureStats() when $default != null:
return $default(_that.totalChestsOpened,_that.totalCardsCollected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TreasureStats implements TreasureStats {
  const _TreasureStats({@JsonKey(name: 'total_chests_opened') required this.totalChestsOpened, @JsonKey(name: 'total_cards_collected') required this.totalCardsCollected});
  factory _TreasureStats.fromJson(Map<String, dynamic> json) => _$TreasureStatsFromJson(json);

@override@JsonKey(name: 'total_chests_opened') final  int totalChestsOpened;
@override@JsonKey(name: 'total_cards_collected') final  int totalCardsCollected;

/// Create a copy of TreasureStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasureStatsCopyWith<_TreasureStats> get copyWith => __$TreasureStatsCopyWithImpl<_TreasureStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasureStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasureStats&&(identical(other.totalChestsOpened, totalChestsOpened) || other.totalChestsOpened == totalChestsOpened)&&(identical(other.totalCardsCollected, totalCardsCollected) || other.totalCardsCollected == totalCardsCollected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalChestsOpened,totalCardsCollected);
}

@override
String toString() {
    return 'TreasureStats(totalChestsOpened: $totalChestsOpened, totalCardsCollected: $totalCardsCollected)';
}


}

/// @nodoc
abstract mixin class _$TreasureStatsCopyWith<$Res> implements $TreasureStatsCopyWith<$Res> {
  factory _$TreasureStatsCopyWith(_TreasureStats value, $Res Function(_TreasureStats) _then) = __$TreasureStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_chests_opened') int totalChestsOpened,@JsonKey(name: 'total_cards_collected') int totalCardsCollected
});




}
/// @nodoc
class __$TreasureStatsCopyWithImpl<$Res>
    implements _$TreasureStatsCopyWith<$Res> {
  __$TreasureStatsCopyWithImpl(this._self, this._then);

  final _TreasureStats _self;
  final $Res Function(_TreasureStats) _then;

/// Create a copy of TreasureStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalChestsOpened = null,Object? totalCardsCollected = null,}) {
  return _then(_TreasureStats(
totalChestsOpened: null == totalChestsOpened ? _self.totalChestsOpened : totalChestsOpened // ignore: cast_nullable_to_non_nullable
as int,totalCardsCollected: null == totalCardsCollected ? _self.totalCardsCollected : totalCardsCollected // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
