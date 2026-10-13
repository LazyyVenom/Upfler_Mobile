import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';

const meJson = {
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
    {'id': 'a1', 'platform': 'GITHUB', 'url': 'https://github.com/ada'},
  ],
};

UserMe testUser([Map<String, dynamic> overrides = const {}]) {
  return UserMe.fromJson({...meJson, ...overrides});
}

class FakeSession extends SessionController {
  FakeSession(this._user);

  final UserMe _user;

  @override
  SessionState build() => SessionState.signedIn(_user);
}

String requestPath(String path) => Uri.parse(path).path;
