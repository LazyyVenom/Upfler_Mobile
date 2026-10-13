// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_sessions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FocusSessionsState {

 List<FocusSessionResponse> get sessions; FocusSettings? get settings; FocusStats? get stats; List<FocusSessionCreate> get pending; bool get loading; String? get sessionsError; bool get statsLoading; String? get statsError;
/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusSessionsStateCopyWith<FocusSessionsState> get copyWith => _$FocusSessionsStateCopyWithImpl<FocusSessionsState>(this as FocusSessionsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FocusSessionsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusSessionsState&&const DeepCollectionEquality().equals(other.sessions, _this.sessions)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&const DeepCollectionEquality().equals(other.pending, _this.pending)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.sessionsError, _this.sessionsError) || other.sessionsError == _this.sessionsError)&&(identical(other.statsLoading, _this.statsLoading) || other.statsLoading == _this.statsLoading)&&(identical(other.statsError, _this.statsError) || other.statsError == _this.statsError));
}


@override
int get hashCode {
  final _this = this as FocusSessionsState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sessions),_this.settings,_this.stats,const DeepCollectionEquality().hash(_this.pending),_this.loading,_this.sessionsError,_this.statsLoading,_this.statsError);
}

@override
String toString() {
  final _this = this as FocusSessionsState;
  return 'FocusSessionsState(sessions: ${_this.sessions}, settings: ${_this.settings}, stats: ${_this.stats}, pending: ${_this.pending}, loading: ${_this.loading}, sessionsError: ${_this.sessionsError}, statsLoading: ${_this.statsLoading}, statsError: ${_this.statsError})';
}


}

/// @nodoc
abstract mixin class $FocusSessionsStateCopyWith<$Res>  {
  factory $FocusSessionsStateCopyWith(FocusSessionsState value, $Res Function(FocusSessionsState) _then) = _$FocusSessionsStateCopyWithImpl;
@useResult
$Res call({
 List<FocusSessionResponse> sessions, FocusSettings? settings, FocusStats? stats, List<FocusSessionCreate> pending, bool loading, String? sessionsError, bool statsLoading, String? statsError
});


$FocusSettingsCopyWith<$Res>? get settings;$FocusStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class _$FocusSessionsStateCopyWithImpl<$Res>
    implements $FocusSessionsStateCopyWith<$Res> {
  _$FocusSessionsStateCopyWithImpl(this._self, this._then);

  final FocusSessionsState _self;
  final $Res Function(FocusSessionsState) _then;

/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessions = null,Object? settings = freezed,Object? stats = freezed,Object? pending = null,Object? loading = null,Object? sessionsError = freezed,Object? statsLoading = null,Object? statsError = freezed,}) {
  return _then(FocusSessionsState(
sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<FocusSessionResponse>,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as FocusSettings?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as FocusStats?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<FocusSessionCreate>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,sessionsError: freezed == sessionsError ? _self.sessionsError : sessionsError // ignore: cast_nullable_to_non_nullable
as String?,statsLoading: null == statsLoading ? _self.statsLoading : statsLoading // ignore: cast_nullable_to_non_nullable
as bool,statsError: freezed == statsError ? _self.statsError : statsError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocusSettingsCopyWith<$Res>? get settings {
    if (_self.settings == null) {
    return null;
  }

  return $FocusSettingsCopyWith<$Res>(_self.settings!, (value) {
    return _then(_self.copyWith(settings: value));
  });
}/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocusStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $FocusStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [FocusSessionsState].
extension FocusSessionsStatePatterns on FocusSessionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusSessionsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusSessionsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusSessionsState value)  $default,){
final _that = this;
switch (_that) {
case _FocusSessionsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusSessionsState value)?  $default,){
final _that = this;
switch (_that) {
case _FocusSessionsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FocusSessionResponse> sessions,  FocusSettings? settings,  FocusStats? stats,  List<FocusSessionCreate> pending,  bool loading,  String? sessionsError,  bool statsLoading,  String? statsError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusSessionsState() when $default != null:
return $default(_that.sessions,_that.settings,_that.stats,_that.pending,_that.loading,_that.sessionsError,_that.statsLoading,_that.statsError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FocusSessionResponse> sessions,  FocusSettings? settings,  FocusStats? stats,  List<FocusSessionCreate> pending,  bool loading,  String? sessionsError,  bool statsLoading,  String? statsError)  $default,) {final _that = this;
switch (_that) {
case _FocusSessionsState():
return $default(_that.sessions,_that.settings,_that.stats,_that.pending,_that.loading,_that.sessionsError,_that.statsLoading,_that.statsError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FocusSessionResponse> sessions,  FocusSettings? settings,  FocusStats? stats,  List<FocusSessionCreate> pending,  bool loading,  String? sessionsError,  bool statsLoading,  String? statsError)?  $default,) {final _that = this;
switch (_that) {
case _FocusSessionsState() when $default != null:
return $default(_that.sessions,_that.settings,_that.stats,_that.pending,_that.loading,_that.sessionsError,_that.statsLoading,_that.statsError);case _:
  return null;

}
}

}

/// @nodoc


class _FocusSessionsState implements FocusSessionsState {
  const _FocusSessionsState({ List<FocusSessionResponse> sessions = const <FocusSessionResponse>[], this.settings, this.stats,  List<FocusSessionCreate> pending = const <FocusSessionCreate>[], this.loading = false, this.sessionsError, this.statsLoading = false, this.statsError}): _sessions = sessions,_pending = pending;
  

 final  List<FocusSessionResponse> _sessions;
@override@JsonKey() List<FocusSessionResponse> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

@override final  FocusSettings? settings;
@override final  FocusStats? stats;
 final  List<FocusSessionCreate> _pending;
@override@JsonKey() List<FocusSessionCreate> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}

@override@JsonKey() final  bool loading;
@override final  String? sessionsError;
@override@JsonKey() final  bool statsLoading;
@override final  String? statsError;

/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusSessionsStateCopyWith<_FocusSessionsState> get copyWith => __$FocusSessionsStateCopyWithImpl<_FocusSessionsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusSessionsState&&const DeepCollectionEquality().equals(other.sessions, _sessions)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other.pending, _pending)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.sessionsError, sessionsError) || other.sessionsError == sessionsError)&&(identical(other.statsLoading, statsLoading) || other.statsLoading == statsLoading)&&(identical(other.statsError, statsError) || other.statsError == statsError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sessions),settings,stats,const DeepCollectionEquality().hash(_pending),loading,sessionsError,statsLoading,statsError);
}

@override
String toString() {
    return 'FocusSessionsState(sessions: $sessions, settings: $settings, stats: $stats, pending: $pending, loading: $loading, sessionsError: $sessionsError, statsLoading: $statsLoading, statsError: $statsError)';
}


}

/// @nodoc
abstract mixin class _$FocusSessionsStateCopyWith<$Res> implements $FocusSessionsStateCopyWith<$Res> {
  factory _$FocusSessionsStateCopyWith(_FocusSessionsState value, $Res Function(_FocusSessionsState) _then) = __$FocusSessionsStateCopyWithImpl;
@override @useResult
$Res call({
 List<FocusSessionResponse> sessions, FocusSettings? settings, FocusStats? stats, List<FocusSessionCreate> pending, bool loading, String? sessionsError, bool statsLoading, String? statsError
});


@override $FocusSettingsCopyWith<$Res>? get settings;@override $FocusStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class __$FocusSessionsStateCopyWithImpl<$Res>
    implements _$FocusSessionsStateCopyWith<$Res> {
  __$FocusSessionsStateCopyWithImpl(this._self, this._then);

  final _FocusSessionsState _self;
  final $Res Function(_FocusSessionsState) _then;

/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessions = null,Object? settings = freezed,Object? stats = freezed,Object? pending = null,Object? loading = null,Object? sessionsError = freezed,Object? statsLoading = null,Object? statsError = freezed,}) {
  return _then(_FocusSessionsState(
sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<FocusSessionResponse>,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as FocusSettings?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as FocusStats?,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<FocusSessionCreate>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,sessionsError: freezed == sessionsError ? _self.sessionsError : sessionsError // ignore: cast_nullable_to_non_nullable
as String?,statsLoading: null == statsLoading ? _self.statsLoading : statsLoading // ignore: cast_nullable_to_non_nullable
as bool,statsError: freezed == statsError ? _self.statsError : statsError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocusSettingsCopyWith<$Res>? get settings {
    if (_self.settings == null) {
    return null;
  }

  return $FocusSettingsCopyWith<$Res>(_self.settings!, (value) {
    return _then(_self.copyWith(settings: value));
  });
}/// Create a copy of FocusSessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocusStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $FocusStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
