import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences_update.dart';
import 'package:upfler_mobile/features/profile/models/password_change.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/models/social_profile.dart';
import 'package:upfler_mobile/features/profile/models/social_profile_item.dart';
import 'package:upfler_mobile/features/profile/models/suggested_user.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/profile/models/user_patch.dart';
import 'package:upfler_mobile/features/profile/models/user_search.dart';

class ProfileRepository {
  ProfileRepository(this._dio);

  final Dio _dio;

  Future<UserMe> fetchMe() async {
    final res = await _dio.get<Map<String, dynamic>>(Endpoints.me);
    return UserMe.fromJson(res.data!);
  }

  Future<UserMe> updateMe(UserPatch patch) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      Endpoints.me,
      data: patch.toJson(),
    );
    return UserMe.fromJson(res.data!);
  }

  Future<UserMe> updateMeFields(Map<String, Object?> fields) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      Endpoints.me,
      data: fields,
    );
    return UserMe.fromJson(res.data!);
  }

  Future<void> deleteMe({String? password}) async {
    await _dio.delete<void>(
      Endpoints.me,
      data: {'current_password': ?password},
    );
  }

  Future<Token?> changePassword(PasswordChange change) async {
    final res = await _dio.post<Map<String, dynamic>>(
      Endpoints.passwordMe,
      data: change.toJson(),
    );
    final data = res.data;
    return data == null ? null : Token.fromJson(data);
  }

  Future<PublicProfile> fetchPublicProfile(String username) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.userProfile}/${Uri.encodeComponent(username)}',
    );
    return PublicProfile.fromJson(res.data!);
  }

  Future<bool> isUsernameAvailable(String username) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.usernameAvailable,
      queryParameters: {'username': username},
    );
    return res.data!['available'] as bool;
  }

  Future<Page<UserSearch>> searchUsers({
    required String query,
    int page = 1,
    int size = 20,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.users,
      queryParameters: {'query': query, 'page': page, 'size': size},
    );
    return Page.fromJson(res.data!, UserSearch.fromJson);
  }

  Future<Page<SuggestedUser>> fetchSuggestedUsers({
    int page = 1,
    int size = 5,
  }) async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.suggestedUsers,
      queryParameters: {'page': page, 'size': size},
    );
    return Page.fromJson(res.data!, SuggestedUser.fromJson);
  }

  Future<List<SocialProfile>> updateSocialProfiles(
    List<SocialProfileItem> items,
  ) async {
    final res = await _dio.put<List<dynamic>>(
      Endpoints.socialProfilesMe,
      data: [for (final item in items) item.toJson()],
    );
    return [
      for (final j in res.data!)
        SocialProfile.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<NotificationPreferences> fetchNotificationPreferences() async {
    final res = await _dio.get<Map<String, dynamic>>(
      Endpoints.notificationPreferences,
    );
    return NotificationPreferences.fromJson(res.data!);
  }

  Future<NotificationPreferences> updateNotificationPreferences(
    NotificationPreferencesUpdate update,
  ) async {
    final res = await _dio.patch<Map<String, dynamic>>(
      Endpoints.notificationPreferences,
      data: update.toJson(),
    );
    return NotificationPreferences.fromJson(res.data!);
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(dioProvider)),
);
