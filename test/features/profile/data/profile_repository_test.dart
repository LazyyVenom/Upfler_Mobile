import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/account_enums.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences_update.dart';
import 'package:upfler_mobile/features/profile/models/password_change.dart';
import 'package:upfler_mobile/features/profile/models/social_profile_item.dart';
import 'package:upfler_mobile/features/profile/models/user_patch.dart';

import '../../../support/fake_responder_adapter.dart';

const _userJson = {
  'email': 'ada@example.com',
  'username': 'ada',
  'first_name': 'Ada',
  'last_name': 'Lovelace',
  'bio': 'Analyst',
  'avatar_url': null,
  'country_code': 'GB',
  'xp_points': 1250,
  'accent_color': 'indigo',
  'theme': 'dark',
  'timezone': 'Europe/London',
  'has_password': true,
  'social_profiles': [
    {
      'id': '5d1c2b3a-0000-4000-8000-000000000001',
      'platform': 'GITHUB',
      'url': 'https://github.com/ada',
    },
  ],
};

const _publicProfileJson = {
  'name': 'Ada Lovelace',
  'username': 'ada',
  'bio': 'Analyst',
  'mine': false,
  'avatar_url': null,
  'followers': 12,
  'following': 4,
  'follows_you': true,
  'you_follow': false,
  'country_code': 'GB',
  'xp_status': {
    'xp': 1250,
    'level': 3,
    'required_xp': 1000,
    'level_name': 'Builder',
    'tier': 'silver',
    'current_level_xp': 1000,
    'next_level_xp': 2000,
    'xp_into_level': 250,
    'xp_for_next_level': 1000,
    'is_max_level': false,
  },
  'habit_templates': [],
  'interests': [
    {
      'id': '0b5f3c1e-6a2d-4b8e-9f10-2c7d8e9a1b2c',
      'name': 'Fitness',
      'icon_url': 'https://cdn.test/fitness.svg',
    },
  ],
  'social_profiles': [],
  'user_progress': {},
  'goals': {},
  'tasks': {},
};

const _userSearchPage = {
  'items': [
    {
      'username': 'grace',
      'first_name': 'Grace',
      'last_name': 'Hopper',
      'avatar_url': null,
    },
  ],
  'total': 1,
  'page': 1,
  'size': 20,
  'pages': 1,
};

void main() {
  group('ProfileRepository', () {
    test('fetchMe gets /users/me and parses the account', () async {
      final adapter = FakeResponderAdapter.json(_userJson);
      final repo = ProfileRepository(buildFakeDio(adapter));

      final me = await repo.fetchMe();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users/me');
      expect(me.email, 'ada@example.com');
      expect(me.firstName, 'Ada');
      expect(me.xpPoints, 1250);
      expect(me.accentColor, 'indigo');
      expect(me.timezone, 'Europe/London');
      expect(me.hasPassword, isTrue);
      expect(me.socialProfiles.single.platform, 'GITHUB');
    });

    test('updateMe patches only the fields that were set', () async {
      final adapter = FakeResponderAdapter.json(_userJson);
      final repo = ProfileRepository(buildFakeDio(adapter));

      final me = await repo.updateMe(
        const UserPatch(
          firstName: 'Ada',
          accentColor: AccentColor.indigo,
          theme: UserTheme.dark,
        ),
      );

      expect(adapter.last.method, 'PATCH');
      expect(adapter.last.uri.path, '/users/me');
      expect(adapter.last.data, {
        'first_name': 'Ada',
        'accent_color': 'indigo',
        'theme': 'dark',
      });
      expect(me.username, 'ada');
    });

    test('updateMeFields sends explicit nulls to clear fields', () async {
      final adapter = FakeResponderAdapter.json(_userJson);
      final repo = ProfileRepository(buildFakeDio(adapter));

      await repo.updateMeFields({'last_name': null, 'bio': null});

      expect(adapter.last.method, 'PATCH');
      expect(adapter.last.uri.path, '/users/me');
      expect(adapter.last.data, {'last_name': null, 'bio': null});
    });

    test('deleteMe sends the current password in a DELETE body', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = ProfileRepository(buildFakeDio(adapter));

      await repo.deleteMe(password: 'password123');

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.uri.path, '/users/me');
      expect(adapter.last.data, {'current_password': 'password123'});
    });

    test('deleteMe sends an empty body when no password is given', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = ProfileRepository(buildFakeDio(adapter));

      await repo.deleteMe();

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.data, <String, dynamic>{});
    });

    test('changePassword posts both passwords and parses new tokens', () async {
      final adapter = FakeResponderAdapter.json({
        'access_token': 'access-2',
        'refresh_token': 'refresh-2',
        'token_type': 'bearer',
      });
      final repo = ProfileRepository(buildFakeDio(adapter));

      final token = await repo.changePassword(
        const PasswordChange(
          currentPassword: 'old-password',
          newPassword: 'new-password',
        ),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.uri.path, '/users/me/password');
      expect(adapter.last.data, {
        'current_password': 'old-password',
        'new_password': 'new-password',
      });
      expect(
        token,
        const Token(accessToken: 'access-2', refreshToken: 'refresh-2'),
      );
    });

    test('changePassword returns null when the response has no body', () async {
      final adapter = FakeResponderAdapter.json(null);
      final repo = ProfileRepository(buildFakeDio(adapter));

      final token = await repo.changePassword(
        const PasswordChange(newPassword: 'new-password'),
      );

      expect(token, isNull);
      expect(adapter.last.data, {'new_password': 'new-password'});
    });

    test('fetchPublicProfile gets the profile path and parses it', () async {
      final adapter = FakeResponderAdapter.json(_publicProfileJson);
      final repo = ProfileRepository(buildFakeDio(adapter));

      final profile = await repo.fetchPublicProfile('ada');

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users/profile/ada');
      expect(profile.name, 'Ada Lovelace');
      expect(profile.followers, 12);
      expect(profile.followsYou, isTrue);
      expect(profile.youFollow, isFalse);
      expect(profile.interests.single.name, 'Fitness');
      expect(profile.socialProfiles, isEmpty);
    });

    test(
      'isUsernameAvailable queries the username and parses availability',
      () async {
        final adapter = FakeResponderAdapter.json({'available': false});
        final repo = ProfileRepository(buildFakeDio(adapter));

        final available = await repo.isUsernameAvailable('ada');

        expect(adapter.last.method, 'GET');
        expect(adapter.last.uri.path, '/users/username-available');
        expect(adapter.last.uri.queryParameters, {'username': 'ada'});
        expect(available, isFalse);
      },
    );

    test('searchUsers sends the query and parses the page', () async {
      final adapter = FakeResponderAdapter.json(_userSearchPage);
      final repo = ProfileRepository(buildFakeDio(adapter));

      final page = await repo.searchUsers(query: 'gra');

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users');
      expect(adapter.last.uri.queryParameters, {
        'query': 'gra',
        'page': '1',
        'size': '20',
      });
      expect(page.total, 1);
      expect(page.items.single.username, 'grace');
      expect(page.items.single.lastName, 'Hopper');
    });

    test('fetchSuggestedUsers gets the suggestions page', () async {
      final adapter = FakeResponderAdapter.json({
        'items': [
          {
            'username': 'grace',
            'name': 'Grace Hopper',
            'avatar_url': null,
            'bio': null,
            'xp_points': 900,
          },
        ],
        'total': 1,
        'page': 1,
        'size': 5,
        'pages': 1,
      });
      final repo = ProfileRepository(buildFakeDio(adapter));

      final page = await repo.fetchSuggestedUsers();

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users/suggested');
      expect(adapter.last.uri.queryParameters, {'page': '1', 'size': '5'});
      expect(page.items.single.name, 'Grace Hopper');
      expect(page.items.single.xpPoints, 900);
    });

    test(
      'updateSocialProfiles puts the list and parses the saved links',
      () async {
        final adapter = FakeResponderAdapter.json([
          {
            'id': '5d1c2b3a-0000-4000-8000-000000000001',
            'platform': 'GITHUB',
            'url': 'https://github.com/ada',
          },
        ]);
        final repo = ProfileRepository(buildFakeDio(adapter));

        final saved = await repo.updateSocialProfiles(const [
          SocialProfileItem(
            platform: SocialPlatform.github,
            url: 'https://github.com/ada',
          ),
        ]);

        expect(adapter.last.method, 'PUT');
        expect(adapter.last.uri.path, '/users/me/social-profiles');
        expect(adapter.last.data, [
          {'platform': 'GITHUB', 'url': 'https://github.com/ada'},
        ]);
        expect(saved.single.url, 'https://github.com/ada');
      },
    );

    test(
      'fetchNotificationPreferences gets and parses the preferences',
      () async {
        final adapter = FakeResponderAdapter.json({
          'social_alerts': true,
          'streak_reminders': false,
        });
        final repo = ProfileRepository(buildFakeDio(adapter));

        final prefs = await repo.fetchNotificationPreferences();

        expect(adapter.last.method, 'GET');
        expect(adapter.last.uri.path, '/users/me/notification-preferences');
        expect(prefs.socialAlerts, isTrue);
        expect(prefs.streakReminders, isFalse);
      },
    );

    test('updateNotificationPreferences patches only the given flag', () async {
      final adapter = FakeResponderAdapter.json({
        'social_alerts': false,
        'streak_reminders': false,
      });
      final repo = ProfileRepository(buildFakeDio(adapter));

      final prefs = await repo.updateNotificationPreferences(
        const NotificationPreferencesUpdate(socialAlerts: false),
      );

      expect(adapter.last.method, 'PATCH');
      expect(adapter.last.uri.path, '/users/me/notification-preferences');
      expect(adapter.last.data, {'social_alerts': false});
      expect(prefs.socialAlerts, isFalse);
    });
  });
}
