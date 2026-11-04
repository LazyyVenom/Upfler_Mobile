import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/gamification/models/xp_status.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';
import 'package:upfler_mobile/features/profile/models/profile_goal.dart';
import 'package:upfler_mobile/features/profile/models/social_profile.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';

part 'public_profile.freezed.dart';
part 'public_profile.g.dart';

@freezed
abstract class PublicProfile with _$PublicProfile {
  const factory PublicProfile({
    required String name,
    required String username,
    String? bio,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'country_code') String? countryCode,
    @Default(false) bool mine,
    @Default(0) int followers,
    @Default(0) int following,
    @JsonKey(name: 'follows_you') @Default(false) bool followsYou,
    @JsonKey(name: 'you_follow') @Default(false) bool youFollow,
    @JsonKey(name: 'xp_status') XpStatus? xpStatus,
    @JsonKey(name: 'habit_templates')
    @Default(<HabitTemplate>[])
    List<HabitTemplate> habitTemplates,
    @Default(<Category>[]) List<Category> interests,
    @JsonKey(name: 'social_profiles')
    @Default(<SocialProfile>[])
    List<SocialProfile> socialProfiles,
    @JsonKey(name: 'user_progress')
    @Default(<String, List<UserHabit>>{})
    Map<String, List<UserHabit>> userProgress,
    @Default(<String, List<ProfileGoal>>{})
    Map<String, List<ProfileGoal>> goals,
    @JsonKey(name: 'progress_trackers')
    @Default(<String, List<Tracker>>{})
    Map<String, List<Tracker>> progressTrackers,
    @Default(<String, List<Learning>>{}) Map<String, List<Learning>> learnings,
  }) = _PublicProfile;

  factory PublicProfile.fromJson(Map<String, dynamic> json) =>
      _$PublicProfileFromJson(json);
}
