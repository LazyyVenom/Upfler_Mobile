// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_quote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Quote {

 String get id; String get text; String? get author; String get category;
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteCopyWith<Quote> get copyWith => _$QuoteCopyWithImpl<Quote>(this as Quote, _$identity);

  /// Serializes this Quote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Quote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quote&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.category, _this.category) || other.category == _this.category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Quote;
  return Object.hash(runtimeType,_this.id,_this.text,_this.author,_this.category);
}

@override
String toString() {
  final _this = this as Quote;
  return 'Quote(id: ${_this.id}, text: ${_this.text}, author: ${_this.author}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $QuoteCopyWith<$Res>  {
  factory $QuoteCopyWith(Quote value, $Res Function(Quote) _then) = _$QuoteCopyWithImpl;
@useResult
$Res call({
 String id, String text, String? author, String category
});




}
/// @nodoc
class _$QuoteCopyWithImpl<$Res>
    implements $QuoteCopyWith<$Res> {
  _$QuoteCopyWithImpl(this._self, this._then);

  final Quote _self;
  final $Res Function(Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? author = freezed,Object? category = null,}) {
  return _then(Quote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Quote].
extension QuotePatterns on Quote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quote value)  $default,){
final _that = this;
switch (_that) {
case _Quote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quote value)?  $default,){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text,  String? author,  String category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.id,_that.text,_that.author,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text,  String? author,  String category)  $default,) {final _that = this;
switch (_that) {
case _Quote():
return $default(_that.id,_that.text,_that.author,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text,  String? author,  String category)?  $default,) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.id,_that.text,_that.author,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Quote implements Quote {
  const _Quote({required this.id, required this.text, this.author, this.category = 'GENERAL'});
  factory _Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);

@override final  String id;
@override final  String text;
@override final  String? author;
@override@JsonKey() final  String category;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteCopyWith<_Quote> get copyWith => __$QuoteCopyWithImpl<_Quote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quote&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.author, author) || other.author == author)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,author,category);
}

@override
String toString() {
    return 'Quote(id: $id, text: $text, author: $author, category: $category)';
}


}

/// @nodoc
abstract mixin class _$QuoteCopyWith<$Res> implements $QuoteCopyWith<$Res> {
  factory _$QuoteCopyWith(_Quote value, $Res Function(_Quote) _then) = __$QuoteCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, String? author, String category
});




}
/// @nodoc
class __$QuoteCopyWithImpl<$Res>
    implements _$QuoteCopyWith<$Res> {
  __$QuoteCopyWithImpl(this._self, this._then);

  final _Quote _self;
  final $Res Function(_Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? author = freezed,Object? category = null,}) {
  return _then(_Quote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$QuotePet {

 String get id; String get nickname;@JsonKey(name: 'species_id') String get speciesId; int get level;
/// Create a copy of QuotePet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotePetCopyWith<QuotePet> get copyWith => _$QuotePetCopyWithImpl<QuotePet>(this as QuotePet, _$identity);

  /// Serializes this QuotePet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuotePet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePet&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.speciesId, _this.speciesId) || other.speciesId == _this.speciesId)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuotePet;
  return Object.hash(runtimeType,_this.id,_this.nickname,_this.speciesId,_this.level);
}

@override
String toString() {
  final _this = this as QuotePet;
  return 'QuotePet(id: ${_this.id}, nickname: ${_this.nickname}, speciesId: ${_this.speciesId}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $QuotePetCopyWith<$Res>  {
  factory $QuotePetCopyWith(QuotePet value, $Res Function(QuotePet) _then) = _$QuotePetCopyWithImpl;
@useResult
$Res call({
 String id, String nickname,@JsonKey(name: 'species_id') String speciesId, int level
});




}
/// @nodoc
class _$QuotePetCopyWithImpl<$Res>
    implements $QuotePetCopyWith<$Res> {
  _$QuotePetCopyWithImpl(this._self, this._then);

  final QuotePet _self;
  final $Res Function(QuotePet) _then;

/// Create a copy of QuotePet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nickname = null,Object? speciesId = null,Object? level = null,}) {
  return _then(QuotePet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,speciesId: null == speciesId ? _self.speciesId : speciesId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [QuotePet].
extension QuotePetPatterns on QuotePet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuotePet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuotePet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuotePet value)  $default,){
final _that = this;
switch (_that) {
case _QuotePet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuotePet value)?  $default,){
final _that = this;
switch (_that) {
case _QuotePet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nickname, @JsonKey(name: 'species_id')  String speciesId,  int level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuotePet() when $default != null:
return $default(_that.id,_that.nickname,_that.speciesId,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nickname, @JsonKey(name: 'species_id')  String speciesId,  int level)  $default,) {final _that = this;
switch (_that) {
case _QuotePet():
return $default(_that.id,_that.nickname,_that.speciesId,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nickname, @JsonKey(name: 'species_id')  String speciesId,  int level)?  $default,) {final _that = this;
switch (_that) {
case _QuotePet() when $default != null:
return $default(_that.id,_that.nickname,_that.speciesId,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuotePet implements QuotePet {
  const _QuotePet({required this.id, required this.nickname, @JsonKey(name: 'species_id') required this.speciesId, required this.level});
  factory _QuotePet.fromJson(Map<String, dynamic> json) => _$QuotePetFromJson(json);

@override final  String id;
@override final  String nickname;
@override@JsonKey(name: 'species_id') final  String speciesId;
@override final  int level;

/// Create a copy of QuotePet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuotePetCopyWith<_QuotePet> get copyWith => __$QuotePetCopyWithImpl<_QuotePet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuotePetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuotePet&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.speciesId, speciesId) || other.speciesId == speciesId)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nickname,speciesId,level);
}

@override
String toString() {
    return 'QuotePet(id: $id, nickname: $nickname, speciesId: $speciesId, level: $level)';
}


}

/// @nodoc
abstract mixin class _$QuotePetCopyWith<$Res> implements $QuotePetCopyWith<$Res> {
  factory _$QuotePetCopyWith(_QuotePet value, $Res Function(_QuotePet) _then) = __$QuotePetCopyWithImpl;
@override @useResult
$Res call({
 String id, String nickname,@JsonKey(name: 'species_id') String speciesId, int level
});




}
/// @nodoc
class __$QuotePetCopyWithImpl<$Res>
    implements _$QuotePetCopyWith<$Res> {
  __$QuotePetCopyWithImpl(this._self, this._then);

  final _QuotePet _self;
  final $Res Function(_QuotePet) _then;

/// Create a copy of QuotePet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nickname = null,Object? speciesId = null,Object? level = null,}) {
  return _then(_QuotePet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,speciesId: null == speciesId ? _self.speciesId : speciesId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PetQuote {

 Quote? get quote; QuotePet? get pet;
/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetQuoteCopyWith<PetQuote> get copyWith => _$PetQuoteCopyWithImpl<PetQuote>(this as PetQuote, _$identity);

  /// Serializes this PetQuote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetQuote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetQuote&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.pet, _this.pet) || other.pet == _this.pet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetQuote;
  return Object.hash(runtimeType,_this.quote,_this.pet);
}

@override
String toString() {
  final _this = this as PetQuote;
  return 'PetQuote(quote: ${_this.quote}, pet: ${_this.pet})';
}


}

/// @nodoc
abstract mixin class $PetQuoteCopyWith<$Res>  {
  factory $PetQuoteCopyWith(PetQuote value, $Res Function(PetQuote) _then) = _$PetQuoteCopyWithImpl;
@useResult
$Res call({
 Quote? quote, QuotePet? pet
});


$QuoteCopyWith<$Res>? get quote;$QuotePetCopyWith<$Res>? get pet;

}
/// @nodoc
class _$PetQuoteCopyWithImpl<$Res>
    implements $PetQuoteCopyWith<$Res> {
  _$PetQuoteCopyWithImpl(this._self, this._then);

  final PetQuote _self;
  final $Res Function(PetQuote) _then;

/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quote = freezed,Object? pet = freezed,}) {
  return _then(PetQuote(
quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote?,pet: freezed == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as QuotePet?,
  ));
}
/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuoteCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $QuoteCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuotePetCopyWith<$Res>? get pet {
    if (_self.pet == null) {
    return null;
  }

  return $QuotePetCopyWith<$Res>(_self.pet!, (value) {
    return _then(_self.copyWith(pet: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetQuote].
extension PetQuotePatterns on PetQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetQuote value)  $default,){
final _that = this;
switch (_that) {
case _PetQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetQuote value)?  $default,){
final _that = this;
switch (_that) {
case _PetQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Quote? quote,  QuotePet? pet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetQuote() when $default != null:
return $default(_that.quote,_that.pet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Quote? quote,  QuotePet? pet)  $default,) {final _that = this;
switch (_that) {
case _PetQuote():
return $default(_that.quote,_that.pet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Quote? quote,  QuotePet? pet)?  $default,) {final _that = this;
switch (_that) {
case _PetQuote() when $default != null:
return $default(_that.quote,_that.pet);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetQuote implements PetQuote {
  const _PetQuote({this.quote, this.pet});
  factory _PetQuote.fromJson(Map<String, dynamic> json) => _$PetQuoteFromJson(json);

@override final  Quote? quote;
@override final  QuotePet? pet;

/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetQuoteCopyWith<_PetQuote> get copyWith => __$PetQuoteCopyWithImpl<_PetQuote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetQuoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetQuote&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.pet, pet) || other.pet == pet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quote,pet);
}

@override
String toString() {
    return 'PetQuote(quote: $quote, pet: $pet)';
}


}

/// @nodoc
abstract mixin class _$PetQuoteCopyWith<$Res> implements $PetQuoteCopyWith<$Res> {
  factory _$PetQuoteCopyWith(_PetQuote value, $Res Function(_PetQuote) _then) = __$PetQuoteCopyWithImpl;
@override @useResult
$Res call({
 Quote? quote, QuotePet? pet
});


@override $QuoteCopyWith<$Res>? get quote;@override $QuotePetCopyWith<$Res>? get pet;

}
/// @nodoc
class __$PetQuoteCopyWithImpl<$Res>
    implements _$PetQuoteCopyWith<$Res> {
  __$PetQuoteCopyWithImpl(this._self, this._then);

  final _PetQuote _self;
  final $Res Function(_PetQuote) _then;

/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quote = freezed,Object? pet = freezed,}) {
  return _then(_PetQuote(
quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote?,pet: freezed == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as QuotePet?,
  ));
}

/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuoteCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $QuoteCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}/// Create a copy of PetQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuotePetCopyWith<$Res>? get pet {
    if (_self.pet == null) {
    return null;
  }

  return $QuotePetCopyWith<$Res>(_self.pet!, (value) {
    return _then(_self.copyWith(pet: value));
  });
}
}

// dart format on
