// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicProfile {

 String get name; String get username; String? get bio;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'country_code') String? get countryCode; bool get mine; int get followers; int get following;@JsonKey(name: 'follows_you') bool get followsYou;@JsonKey(name: 'you_follow') bool get youFollow;@JsonKey(name: 'xp_status') XpStatus? get xpStatus;@JsonKey(name: 'habit_templates') List<HabitTemplate> get habitTemplates; List<Category> get interests;@JsonKey(name: 'social_profiles') List<SocialProfile> get socialProfiles;@JsonKey(name: 'user_progress') Map<String, List<UserHabit>> get userProgress; Map<String, List<ProfileGoal>> get goals;@JsonKey(name: 'progress_trackers') Map<String, List<Tracker>> get progressTrackers; Map<String, List<Learning>> get learnings;
/// Create a copy of PublicProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublicProfileCopyWith<PublicProfile> get copyWith => _$PublicProfileCopyWithImpl<PublicProfile>(this as PublicProfile, _$identity);

  /// Serializes this PublicProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PublicProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublicProfile&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.mine, _this.mine) || other.mine == _this.mine)&&(identical(other.followers, _this.followers) || other.followers == _this.followers)&&(identical(other.following, _this.following) || other.following == _this.following)&&(identical(other.followsYou, _this.followsYou) || other.followsYou == _this.followsYou)&&(identical(other.youFollow, _this.youFollow) || other.youFollow == _this.youFollow)&&(identical(other.xpStatus, _this.xpStatus) || other.xpStatus == _this.xpStatus)&&const DeepCollectionEquality().equals(other.habitTemplates, _this.habitTemplates)&&const DeepCollectionEquality().equals(other.interests, _this.interests)&&const DeepCollectionEquality().equals(other.socialProfiles, _this.socialProfiles)&&const DeepCollectionEquality().equals(other.userProgress, _this.userProgress)&&const DeepCollectionEquality().equals(other.goals, _this.goals)&&const DeepCollectionEquality().equals(other.progressTrackers, _this.progressTrackers)&&const DeepCollectionEquality().equals(other.learnings, _this.learnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PublicProfile;
  return Object.hash(runtimeType,_this.name,_this.username,_this.bio,_this.avatarUrl,_this.countryCode,_this.mine,_this.followers,_this.following,_this.followsYou,_this.youFollow,_this.xpStatus,const DeepCollectionEquality().hash(_this.habitTemplates),const DeepCollectionEquality().hash(_this.interests),const DeepCollectionEquality().hash(_this.socialProfiles),const DeepCollectionEquality().hash(_this.userProgress),const DeepCollectionEquality().hash(_this.goals),const DeepCollectionEquality().hash(_this.progressTrackers),const DeepCollectionEquality().hash(_this.learnings));
}

@override
String toString() {
  final _this = this as PublicProfile;
  return 'PublicProfile(name: ${_this.name}, username: ${_this.username}, bio: ${_this.bio}, avatarUrl: ${_this.avatarUrl}, countryCode: ${_this.countryCode}, mine: ${_this.mine}, followers: ${_this.followers}, following: ${_this.following}, followsYou: ${_this.followsYou}, youFollow: ${_this.youFollow}, xpStatus: ${_this.xpStatus}, habitTemplates: ${_this.habitTemplates}, interests: ${_this.interests}, socialProfiles: ${_this.socialProfiles}, userProgress: ${_this.userProgress}, goals: ${_this.goals}, progressTrackers: ${_this.progressTrackers}, learnings: ${_this.learnings})';
}


}

/// @nodoc
abstract mixin class $PublicProfileCopyWith<$Res>  {
  factory $PublicProfileCopyWith(PublicProfile value, $Res Function(PublicProfile) _then) = _$PublicProfileCopyWithImpl;
@useResult
$Res call({
 String name, String username, String? bio,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'country_code') String? countryCode, bool mine, int followers, int following,@JsonKey(name: 'follows_you') bool followsYou,@JsonKey(name: 'you_follow') bool youFollow,@JsonKey(name: 'xp_status') XpStatus? xpStatus,@JsonKey(name: 'habit_templates') List<HabitTemplate> habitTemplates, List<Category> interests,@JsonKey(name: 'social_profiles') List<SocialProfile> socialProfiles,@JsonKey(name: 'user_progress') Map<String, List<UserHabit>> userProgress, Map<String, List<ProfileGoal>> goals,@JsonKey(name: 'progress_trackers') Map<String, List<Tracker>> progressTrackers, Map<String, List<Learning>> learnings
});


$XpStatusCopyWith<$Res>? get xpStatus;

}
/// @nodoc
class _$PublicProfileCopyWithImpl<$Res>
    implements $PublicProfileCopyWith<$Res> {
  _$PublicProfileCopyWithImpl(this._self, this._then);

  final PublicProfile _self;
  final $Res Function(PublicProfile) _then;

/// Create a copy of PublicProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? username = null,Object? bio = freezed,Object? avatarUrl = freezed,Object? countryCode = freezed,Object? mine = null,Object? followers = null,Object? following = null,Object? followsYou = null,Object? youFollow = null,Object? xpStatus = freezed,Object? habitTemplates = null,Object? interests = null,Object? socialProfiles = null,Object? userProgress = null,Object? goals = null,Object? progressTrackers = null,Object? learnings = null,}) {
  return _then(PublicProfile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,followers: null == followers ? _self.followers : followers // ignore: cast_nullable_to_non_nullable
as int,following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as int,followsYou: null == followsYou ? _self.followsYou : followsYou // ignore: cast_nullable_to_non_nullable
as bool,youFollow: null == youFollow ? _self.youFollow : youFollow // ignore: cast_nullable_to_non_nullable
as bool,xpStatus: freezed == xpStatus ? _self.xpStatus : xpStatus // ignore: cast_nullable_to_non_nullable
as XpStatus?,habitTemplates: null == habitTemplates ? _self.habitTemplates : habitTemplates // ignore: cast_nullable_to_non_nullable
as List<HabitTemplate>,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<Category>,socialProfiles: null == socialProfiles ? _self.socialProfiles : socialProfiles // ignore: cast_nullable_to_non_nullable
as List<SocialProfile>,userProgress: null == userProgress ? _self.userProgress : userProgress // ignore: cast_nullable_to_non_nullable
as Map<String, List<UserHabit>>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as Map<String, List<ProfileGoal>>,progressTrackers: null == progressTrackers ? _self.progressTrackers : progressTrackers // ignore: cast_nullable_to_non_nullable
as Map<String, List<Tracker>>,learnings: null == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as Map<String, List<Learning>>,
  ));
}
/// Create a copy of PublicProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpStatusCopyWith<$Res>? get xpStatus {
    if (_self.xpStatus == null) {
    return null;
  }

  return $XpStatusCopyWith<$Res>(_self.xpStatus!, (value) {
    return _then(_self.copyWith(xpStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [PublicProfile].
extension PublicProfilePatterns on PublicProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublicProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublicProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublicProfile value)  $default,){
final _that = this;
switch (_that) {
case _PublicProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublicProfile value)?  $default,){
final _that = this;
switch (_that) {
case _PublicProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String username,  String? bio, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'country_code')  String? countryCode,  bool mine,  int followers,  int following, @JsonKey(name: 'follows_you')  bool followsYou, @JsonKey(name: 'you_follow')  bool youFollow, @JsonKey(name: 'xp_status')  XpStatus? xpStatus, @JsonKey(name: 'habit_templates')  List<HabitTemplate> habitTemplates,  List<Category> interests, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles, @JsonKey(name: 'user_progress')  Map<String, List<UserHabit>> userProgress,  Map<String, List<ProfileGoal>> goals, @JsonKey(name: 'progress_trackers')  Map<String, List<Tracker>> progressTrackers,  Map<String, List<Learning>> learnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublicProfile() when $default != null:
return $default(_that.name,_that.username,_that.bio,_that.avatarUrl,_that.countryCode,_that.mine,_that.followers,_that.following,_that.followsYou,_that.youFollow,_that.xpStatus,_that.habitTemplates,_that.interests,_that.socialProfiles,_that.userProgress,_that.goals,_that.progressTrackers,_that.learnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String username,  String? bio, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'country_code')  String? countryCode,  bool mine,  int followers,  int following, @JsonKey(name: 'follows_you')  bool followsYou, @JsonKey(name: 'you_follow')  bool youFollow, @JsonKey(name: 'xp_status')  XpStatus? xpStatus, @JsonKey(name: 'habit_templates')  List<HabitTemplate> habitTemplates,  List<Category> interests, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles, @JsonKey(name: 'user_progress')  Map<String, List<UserHabit>> userProgress,  Map<String, List<ProfileGoal>> goals, @JsonKey(name: 'progress_trackers')  Map<String, List<Tracker>> progressTrackers,  Map<String, List<Learning>> learnings)  $default,) {final _that = this;
switch (_that) {
case _PublicProfile():
return $default(_that.name,_that.username,_that.bio,_that.avatarUrl,_that.countryCode,_that.mine,_that.followers,_that.following,_that.followsYou,_that.youFollow,_that.xpStatus,_that.habitTemplates,_that.interests,_that.socialProfiles,_that.userProgress,_that.goals,_that.progressTrackers,_that.learnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String username,  String? bio, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'country_code')  String? countryCode,  bool mine,  int followers,  int following, @JsonKey(name: 'follows_you')  bool followsYou, @JsonKey(name: 'you_follow')  bool youFollow, @JsonKey(name: 'xp_status')  XpStatus? xpStatus, @JsonKey(name: 'habit_templates')  List<HabitTemplate> habitTemplates,  List<Category> interests, @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles, @JsonKey(name: 'user_progress')  Map<String, List<UserHabit>> userProgress,  Map<String, List<ProfileGoal>> goals, @JsonKey(name: 'progress_trackers')  Map<String, List<Tracker>> progressTrackers,  Map<String, List<Learning>> learnings)?  $default,) {final _that = this;
switch (_that) {
case _PublicProfile() when $default != null:
return $default(_that.name,_that.username,_that.bio,_that.avatarUrl,_that.countryCode,_that.mine,_that.followers,_that.following,_that.followsYou,_that.youFollow,_that.xpStatus,_that.habitTemplates,_that.interests,_that.socialProfiles,_that.userProgress,_that.goals,_that.progressTrackers,_that.learnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublicProfile implements PublicProfile {
  const _PublicProfile({required this.name, required this.username, this.bio, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'country_code') this.countryCode, this.mine = false, this.followers = 0, this.following = 0, @JsonKey(name: 'follows_you') this.followsYou = false, @JsonKey(name: 'you_follow') this.youFollow = false, @JsonKey(name: 'xp_status') this.xpStatus, @JsonKey(name: 'habit_templates')  List<HabitTemplate> habitTemplates = const <HabitTemplate>[],  List<Category> interests = const <Category>[], @JsonKey(name: 'social_profiles')  List<SocialProfile> socialProfiles = const <SocialProfile>[], @JsonKey(name: 'user_progress')  Map<String, List<UserHabit>> userProgress = const <String, List<UserHabit>>{},  Map<String, List<ProfileGoal>> goals = const <String, List<ProfileGoal>>{}, @JsonKey(name: 'progress_trackers')  Map<String, List<Tracker>> progressTrackers = const <String, List<Tracker>>{},  Map<String, List<Learning>> learnings = const <String, List<Learning>>{}}): _habitTemplates = habitTemplates,_interests = interests,_socialProfiles = socialProfiles,_userProgress = userProgress,_goals = goals,_progressTrackers = progressTrackers,_learnings = learnings;
  factory _PublicProfile.fromJson(Map<String, dynamic> json) => _$PublicProfileFromJson(json);

@override final  String name;
@override final  String username;
@override final  String? bio;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'country_code') final  String? countryCode;
@override@JsonKey() final  bool mine;
@override@JsonKey() final  int followers;
@override@JsonKey() final  int following;
@override@JsonKey(name: 'follows_you') final  bool followsYou;
@override@JsonKey(name: 'you_follow') final  bool youFollow;
@override@JsonKey(name: 'xp_status') final  XpStatus? xpStatus;
 final  List<HabitTemplate> _habitTemplates;
@override@JsonKey(name: 'habit_templates') List<HabitTemplate> get habitTemplates {
  if (_habitTemplates is EqualUnmodifiableListView) return _habitTemplates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitTemplates);
}

 final  List<Category> _interests;
@override@JsonKey() List<Category> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

 final  List<SocialProfile> _socialProfiles;
@override@JsonKey(name: 'social_profiles') List<SocialProfile> get socialProfiles {
  if (_socialProfiles is EqualUnmodifiableListView) return _socialProfiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_socialProfiles);
}

 final  Map<String, List<UserHabit>> _userProgress;
@override@JsonKey(name: 'user_progress') Map<String, List<UserHabit>> get userProgress {
  if (_userProgress is EqualUnmodifiableMapView) return _userProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_userProgress);
}

 final  Map<String, List<ProfileGoal>> _goals;
@override@JsonKey() Map<String, List<ProfileGoal>> get goals {
  if (_goals is EqualUnmodifiableMapView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_goals);
}

 final  Map<String, List<Tracker>> _progressTrackers;
@override@JsonKey(name: 'progress_trackers') Map<String, List<Tracker>> get progressTrackers {
  if (_progressTrackers is EqualUnmodifiableMapView) return _progressTrackers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_progressTrackers);
}

 final  Map<String, List<Learning>> _learnings;
@override@JsonKey() Map<String, List<Learning>> get learnings {
  if (_learnings is EqualUnmodifiableMapView) return _learnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_learnings);
}


/// Create a copy of PublicProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublicProfileCopyWith<_PublicProfile> get copyWith => __$PublicProfileCopyWithImpl<_PublicProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublicProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublicProfile&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.mine, mine) || other.mine == mine)&&(identical(other.followers, followers) || other.followers == followers)&&(identical(other.following, following) || other.following == following)&&(identical(other.followsYou, followsYou) || other.followsYou == followsYou)&&(identical(other.youFollow, youFollow) || other.youFollow == youFollow)&&(identical(other.xpStatus, xpStatus) || other.xpStatus == xpStatus)&&const DeepCollectionEquality().equals(other.habitTemplates, _habitTemplates)&&const DeepCollectionEquality().equals(other.interests, _interests)&&const DeepCollectionEquality().equals(other.socialProfiles, _socialProfiles)&&const DeepCollectionEquality().equals(other.userProgress, _userProgress)&&const DeepCollectionEquality().equals(other.goals, _goals)&&const DeepCollectionEquality().equals(other.progressTrackers, _progressTrackers)&&const DeepCollectionEquality().equals(other.learnings, _learnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,username,bio,avatarUrl,countryCode,mine,followers,following,followsYou,youFollow,xpStatus,const DeepCollectionEquality().hash(_habitTemplates),const DeepCollectionEquality().hash(_interests),const DeepCollectionEquality().hash(_socialProfiles),const DeepCollectionEquality().hash(_userProgress),const DeepCollectionEquality().hash(_goals),const DeepCollectionEquality().hash(_progressTrackers),const DeepCollectionEquality().hash(_learnings));
}

@override
String toString() {
    return 'PublicProfile(name: $name, username: $username, bio: $bio, avatarUrl: $avatarUrl, countryCode: $countryCode, mine: $mine, followers: $followers, following: $following, followsYou: $followsYou, youFollow: $youFollow, xpStatus: $xpStatus, habitTemplates: $habitTemplates, interests: $interests, socialProfiles: $socialProfiles, userProgress: $userProgress, goals: $goals, progressTrackers: $progressTrackers, learnings: $learnings)';
}


}

/// @nodoc
abstract mixin class _$PublicProfileCopyWith<$Res> implements $PublicProfileCopyWith<$Res> {
  factory _$PublicProfileCopyWith(_PublicProfile value, $Res Function(_PublicProfile) _then) = __$PublicProfileCopyWithImpl;
@override @useResult
$Res call({
 String name, String username, String? bio,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'country_code') String? countryCode, bool mine, int followers, int following,@JsonKey(name: 'follows_you') bool followsYou,@JsonKey(name: 'you_follow') bool youFollow,@JsonKey(name: 'xp_status') XpStatus? xpStatus,@JsonKey(name: 'habit_templates') List<HabitTemplate> habitTemplates, List<Category> interests,@JsonKey(name: 'social_profiles') List<SocialProfile> socialProfiles,@JsonKey(name: 'user_progress') Map<String, List<UserHabit>> userProgress, Map<String, List<ProfileGoal>> goals,@JsonKey(name: 'progress_trackers') Map<String, List<Tracker>> progressTrackers, Map<String, List<Learning>> learnings
});


@override $XpStatusCopyWith<$Res>? get xpStatus;

}
/// @nodoc
class __$PublicProfileCopyWithImpl<$Res>
    implements _$PublicProfileCopyWith<$Res> {
  __$PublicProfileCopyWithImpl(this._self, this._then);

  final _PublicProfile _self;
  final $Res Function(_PublicProfile) _then;

/// Create a copy of PublicProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? username = null,Object? bio = freezed,Object? avatarUrl = freezed,Object? countryCode = freezed,Object? mine = null,Object? followers = null,Object? following = null,Object? followsYou = null,Object? youFollow = null,Object? xpStatus = freezed,Object? habitTemplates = null,Object? interests = null,Object? socialProfiles = null,Object? userProgress = null,Object? goals = null,Object? progressTrackers = null,Object? learnings = null,}) {
  return _then(_PublicProfile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,mine: null == mine ? _self.mine : mine // ignore: cast_nullable_to_non_nullable
as bool,followers: null == followers ? _self.followers : followers // ignore: cast_nullable_to_non_nullable
as int,following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as int,followsYou: null == followsYou ? _self.followsYou : followsYou // ignore: cast_nullable_to_non_nullable
as bool,youFollow: null == youFollow ? _self.youFollow : youFollow // ignore: cast_nullable_to_non_nullable
as bool,xpStatus: freezed == xpStatus ? _self.xpStatus : xpStatus // ignore: cast_nullable_to_non_nullable
as XpStatus?,habitTemplates: null == habitTemplates ? _self._habitTemplates : habitTemplates // ignore: cast_nullable_to_non_nullable
as List<HabitTemplate>,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<Category>,socialProfiles: null == socialProfiles ? _self._socialProfiles : socialProfiles // ignore: cast_nullable_to_non_nullable
as List<SocialProfile>,userProgress: null == userProgress ? _self._userProgress : userProgress // ignore: cast_nullable_to_non_nullable
as Map<String, List<UserHabit>>,goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as Map<String, List<ProfileGoal>>,progressTrackers: null == progressTrackers ? _self._progressTrackers : progressTrackers // ignore: cast_nullable_to_non_nullable
as Map<String, List<Tracker>>,learnings: null == learnings ? _self._learnings : learnings // ignore: cast_nullable_to_non_nullable
as Map<String, List<Learning>>,
  ));
}

/// Create a copy of PublicProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpStatusCopyWith<$Res>? get xpStatus {
    if (_self.xpStatus == null) {
    return null;
  }

  return $XpStatusCopyWith<$Res>(_self.xpStatus!, (value) {
    return _then(_self.copyWith(xpStatus: value));
  });
}
}

// dart format on
