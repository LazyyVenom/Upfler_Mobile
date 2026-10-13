// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Goal {

 String get id; String get title; String? get description; String? get quote;@JsonKey(name: 'publishing_type') PublishingType get publishingType;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCopyWith<Goal> get copyWith => _$GoalCopyWithImpl<Goal>(this as Goal, _$identity);

  /// Serializes this Goal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Goal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Goal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Goal;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.quote,_this.publishingType,_this.createdAt);
}

@override
String toString() {
  final _this = this as Goal;
  return 'Goal(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, quote: ${_this.quote}, publishingType: ${_this.publishingType}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $GoalCopyWith<$Res>  {
  factory $GoalCopyWith(Goal value, $Res Function(Goal) _then) = _$GoalCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, String? quote,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$GoalCopyWithImpl<$Res>
    implements $GoalCopyWith<$Res> {
  _$GoalCopyWithImpl(this._self, this._then);

  final Goal _self;
  final $Res Function(Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? quote = freezed,Object? publishingType = null,Object? createdAt = null,}) {
  return _then(Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Goal].
extension GoalPatterns on Goal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Goal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Goal value)  $default,){
final _that = this;
switch (_that) {
case _Goal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Goal value)?  $default,){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.quote,_that.publishingType,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Goal():
return $default(_that.id,_that.title,_that.description,_that.quote,_that.publishingType,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType publishingType, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.quote,_that.publishingType,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Goal implements Goal {
  const _Goal({required this.id, required this.title, this.description, this.quote, @JsonKey(name: 'publishing_type') required this.publishingType, @JsonKey(name: 'created_at') required this.createdAt});
  factory _Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? description;
@override final  String? quote;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalCopyWith<_Goal> get copyWith => __$GoalCopyWithImpl<_Goal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Goal&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,quote,publishingType,createdAt);
}

@override
String toString() {
    return 'Goal(id: $id, title: $title, description: $description, quote: $quote, publishingType: $publishingType, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$GoalCopyWith<$Res> implements $GoalCopyWith<$Res> {
  factory _$GoalCopyWith(_Goal value, $Res Function(_Goal) _then) = __$GoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, String? quote,@JsonKey(name: 'publishing_type') PublishingType publishingType,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$GoalCopyWithImpl<$Res>
    implements _$GoalCopyWith<$Res> {
  __$GoalCopyWithImpl(this._self, this._then);

  final _Goal _self;
  final $Res Function(_Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? quote = freezed,Object? publishingType = null,Object? createdAt = null,}) {
  return _then(_Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$GoalCreate {

 String get title; String? get description; String? get quote;@JsonKey(name: 'publishing_type') PublishingType get publishingType;
/// Create a copy of GoalCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCreateCopyWith<GoalCreate> get copyWith => _$GoalCreateCopyWithImpl<GoalCreate>(this as GoalCreate, _$identity);

  /// Serializes this GoalCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoalCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalCreate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoalCreate;
  return Object.hash(runtimeType,_this.title,_this.description,_this.quote,_this.publishingType);
}

@override
String toString() {
  final _this = this as GoalCreate;
  return 'GoalCreate(title: ${_this.title}, description: ${_this.description}, quote: ${_this.quote}, publishingType: ${_this.publishingType})';
}


}

/// @nodoc
abstract mixin class $GoalCreateCopyWith<$Res>  {
  factory $GoalCreateCopyWith(GoalCreate value, $Res Function(GoalCreate) _then) = _$GoalCreateCopyWithImpl;
@useResult
$Res call({
 String title, String? description, String? quote,@JsonKey(name: 'publishing_type') PublishingType publishingType
});




}
/// @nodoc
class _$GoalCreateCopyWithImpl<$Res>
    implements $GoalCreateCopyWith<$Res> {
  _$GoalCreateCopyWithImpl(this._self, this._then);

  final GoalCreate _self;
  final $Res Function(GoalCreate) _then;

/// Create a copy of GoalCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = freezed,Object? quote = freezed,Object? publishingType = null,}) {
  return _then(GoalCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalCreate].
extension GoalCreatePatterns on GoalCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalCreate value)  $default,){
final _that = this;
switch (_that) {
case _GoalCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalCreate value)?  $default,){
final _that = this;
switch (_that) {
case _GoalCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType publishingType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalCreate() when $default != null:
return $default(_that.title,_that.description,_that.quote,_that.publishingType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType publishingType)  $default,) {final _that = this;
switch (_that) {
case _GoalCreate():
return $default(_that.title,_that.description,_that.quote,_that.publishingType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType publishingType)?  $default,) {final _that = this;
switch (_that) {
case _GoalCreate() when $default != null:
return $default(_that.title,_that.description,_that.quote,_that.publishingType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoalCreate implements GoalCreate {
  const _GoalCreate({required this.title, this.description, this.quote, @JsonKey(name: 'publishing_type') required this.publishingType});
  factory _GoalCreate.fromJson(Map<String, dynamic> json) => _$GoalCreateFromJson(json);

@override final  String title;
@override final  String? description;
@override final  String? quote;
@override@JsonKey(name: 'publishing_type') final  PublishingType publishingType;

/// Create a copy of GoalCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalCreateCopyWith<_GoalCreate> get copyWith => __$GoalCreateCopyWithImpl<_GoalCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,description,quote,publishingType);
}

@override
String toString() {
    return 'GoalCreate(title: $title, description: $description, quote: $quote, publishingType: $publishingType)';
}


}

/// @nodoc
abstract mixin class _$GoalCreateCopyWith<$Res> implements $GoalCreateCopyWith<$Res> {
  factory _$GoalCreateCopyWith(_GoalCreate value, $Res Function(_GoalCreate) _then) = __$GoalCreateCopyWithImpl;
@override @useResult
$Res call({
 String title, String? description, String? quote,@JsonKey(name: 'publishing_type') PublishingType publishingType
});




}
/// @nodoc
class __$GoalCreateCopyWithImpl<$Res>
    implements _$GoalCreateCopyWith<$Res> {
  __$GoalCreateCopyWithImpl(this._self, this._then);

  final _GoalCreate _self;
  final $Res Function(_GoalCreate) _then;

/// Create a copy of GoalCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = freezed,Object? quote = freezed,Object? publishingType = null,}) {
  return _then(_GoalCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,publishingType: null == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType,
  ));
}


}


/// @nodoc
mixin _$GoalUpdate {

 String? get title; String? get description; String? get quote;@JsonKey(name: 'publishing_type') PublishingType? get publishingType;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearDescription;@JsonKey(includeToJson: false, includeFromJson: false) bool get clearQuote;
/// Create a copy of GoalUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalUpdateCopyWith<GoalUpdate> get copyWith => _$GoalUpdateCopyWithImpl<GoalUpdate>(this as GoalUpdate, _$identity);

  /// Serializes this GoalUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoalUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalUpdate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.publishingType, _this.publishingType) || other.publishingType == _this.publishingType)&&(identical(other.clearDescription, _this.clearDescription) || other.clearDescription == _this.clearDescription)&&(identical(other.clearQuote, _this.clearQuote) || other.clearQuote == _this.clearQuote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoalUpdate;
  return Object.hash(runtimeType,_this.title,_this.description,_this.quote,_this.publishingType,_this.clearDescription,_this.clearQuote);
}

@override
String toString() {
  final _this = this as GoalUpdate;
  return 'GoalUpdate(title: ${_this.title}, description: ${_this.description}, quote: ${_this.quote}, publishingType: ${_this.publishingType}, clearDescription: ${_this.clearDescription}, clearQuote: ${_this.clearQuote})';
}


}

/// @nodoc
abstract mixin class $GoalUpdateCopyWith<$Res>  {
  factory $GoalUpdateCopyWith(GoalUpdate value, $Res Function(GoalUpdate) _then) = _$GoalUpdateCopyWithImpl;
@useResult
$Res call({
 String? title, String? description, String? quote,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(includeToJson: false, includeFromJson: false) bool clearDescription,@JsonKey(includeToJson: false, includeFromJson: false) bool clearQuote
});




}
/// @nodoc
class _$GoalUpdateCopyWithImpl<$Res>
    implements $GoalUpdateCopyWith<$Res> {
  _$GoalUpdateCopyWithImpl(this._self, this._then);

  final GoalUpdate _self;
  final $Res Function(GoalUpdate) _then;

/// Create a copy of GoalUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,Object? quote = freezed,Object? publishingType = freezed,Object? clearDescription = null,Object? clearQuote = null,}) {
  return _then(GoalUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,clearDescription: null == clearDescription ? _self.clearDescription : clearDescription // ignore: cast_nullable_to_non_nullable
as bool,clearQuote: null == clearQuote ? _self.clearQuote : clearQuote // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalUpdate].
extension GoalUpdatePatterns on GoalUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalUpdate value)  $default,){
final _that = this;
switch (_that) {
case _GoalUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _GoalUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearDescription, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearQuote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalUpdate() when $default != null:
return $default(_that.title,_that.description,_that.quote,_that.publishingType,_that.clearDescription,_that.clearQuote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearDescription, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearQuote)  $default,) {final _that = this;
switch (_that) {
case _GoalUpdate():
return $default(_that.title,_that.description,_that.quote,_that.publishingType,_that.clearDescription,_that.clearQuote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? description,  String? quote, @JsonKey(name: 'publishing_type')  PublishingType? publishingType, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearDescription, @JsonKey(includeToJson: false, includeFromJson: false)  bool clearQuote)?  $default,) {final _that = this;
switch (_that) {
case _GoalUpdate() when $default != null:
return $default(_that.title,_that.description,_that.quote,_that.publishingType,_that.clearDescription,_that.clearQuote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoalUpdate extends GoalUpdate {
  const _GoalUpdate({this.title, this.description, this.quote, @JsonKey(name: 'publishing_type') this.publishingType, @JsonKey(includeToJson: false, includeFromJson: false) this.clearDescription = false, @JsonKey(includeToJson: false, includeFromJson: false) this.clearQuote = false}): super._();
  factory _GoalUpdate.fromJson(Map<String, dynamic> json) => _$GoalUpdateFromJson(json);

@override final  String? title;
@override final  String? description;
@override final  String? quote;
@override@JsonKey(name: 'publishing_type') final  PublishingType? publishingType;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearDescription;
@override@JsonKey(includeToJson: false, includeFromJson: false) final  bool clearQuote;

/// Create a copy of GoalUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalUpdateCopyWith<_GoalUpdate> get copyWith => __$GoalUpdateCopyWithImpl<_GoalUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalUpdate&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.publishingType, publishingType) || other.publishingType == publishingType)&&(identical(other.clearDescription, clearDescription) || other.clearDescription == clearDescription)&&(identical(other.clearQuote, clearQuote) || other.clearQuote == clearQuote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,description,quote,publishingType,clearDescription,clearQuote);
}

@override
String toString() {
    return 'GoalUpdate(title: $title, description: $description, quote: $quote, publishingType: $publishingType, clearDescription: $clearDescription, clearQuote: $clearQuote)';
}


}

/// @nodoc
abstract mixin class _$GoalUpdateCopyWith<$Res> implements $GoalUpdateCopyWith<$Res> {
  factory _$GoalUpdateCopyWith(_GoalUpdate value, $Res Function(_GoalUpdate) _then) = __$GoalUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description, String? quote,@JsonKey(name: 'publishing_type') PublishingType? publishingType,@JsonKey(includeToJson: false, includeFromJson: false) bool clearDescription,@JsonKey(includeToJson: false, includeFromJson: false) bool clearQuote
});




}
/// @nodoc
class __$GoalUpdateCopyWithImpl<$Res>
    implements _$GoalUpdateCopyWith<$Res> {
  __$GoalUpdateCopyWithImpl(this._self, this._then);

  final _GoalUpdate _self;
  final $Res Function(_GoalUpdate) _then;

/// Create a copy of GoalUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,Object? quote = freezed,Object? publishingType = freezed,Object? clearDescription = null,Object? clearQuote = null,}) {
  return _then(_GoalUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,publishingType: freezed == publishingType ? _self.publishingType : publishingType // ignore: cast_nullable_to_non_nullable
as PublishingType?,clearDescription: null == clearDescription ? _self.clearDescription : clearDescription // ignore: cast_nullable_to_non_nullable
as bool,clearQuote: null == clearQuote ? _self.clearQuote : clearQuote // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
