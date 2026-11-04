// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicProfile _$PublicProfileFromJson(Map<String, dynamic> json) =>
    _PublicProfile(
      name: json['name'] as String,
      username: json['username'] as String,
      bio: json['bio'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      countryCode: json['country_code'] as String?,
      mine: json['mine'] as bool? ?? false,
      followers: (json['followers'] as num?)?.toInt() ?? 0,
      following: (json['following'] as num?)?.toInt() ?? 0,
      followsYou: json['follows_you'] as bool? ?? false,
      youFollow: json['you_follow'] as bool? ?? false,
      xpStatus: json['xp_status'] == null
          ? null
          : XpStatus.fromJson(json['xp_status'] as Map<String, dynamic>),
      habitTemplates:
          (json['habit_templates'] as List<dynamic>?)
              ?.map((e) => HabitTemplate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HabitTemplate>[],
      interests:
          (json['interests'] as List<dynamic>?)
              ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Category>[],
      socialProfiles:
          (json['social_profiles'] as List<dynamic>?)
              ?.map((e) => SocialProfile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SocialProfile>[],
      userProgress:
          (json['user_progress'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>)
                  .map((e) => UserHabit.fromJson(e as Map<String, dynamic>))
                  .toList(),
            ),
          ) ??
          const <String, List<UserHabit>>{},
      goals:
          (json['goals'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>)
                  .map((e) => ProfileGoal.fromJson(e as Map<String, dynamic>))
                  .toList(),
            ),
          ) ??
          const <String, List<ProfileGoal>>{},
      progressTrackers:
          (json['progress_trackers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>)
                  .map((e) => Tracker.fromJson(e as Map<String, dynamic>))
                  .toList(),
            ),
          ) ??
          const <String, List<Tracker>>{},
      learnings:
          (json['learnings'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>)
                  .map((e) => Learning.fromJson(e as Map<String, dynamic>))
                  .toList(),
            ),
          ) ??
          const <String, List<Learning>>{},
    );

Map<String, dynamic> _$PublicProfileToJson(_PublicProfile instance) =>
    <String, dynamic>{
      'name': instance.name,
      'username': instance.username,
      'bio': instance.bio,
      'avatar_url': instance.avatarUrl,
      'country_code': instance.countryCode,
      'mine': instance.mine,
      'followers': instance.followers,
      'following': instance.following,
      'follows_you': instance.followsYou,
      'you_follow': instance.youFollow,
      'xp_status': instance.xpStatus,
      'habit_templates': instance.habitTemplates,
      'interests': instance.interests,
      'social_profiles': instance.socialProfiles,
      'user_progress': instance.userProgress,
      'goals': instance.goals,
      'progress_trackers': instance.progressTrackers,
      'learnings': instance.learnings,
    };
