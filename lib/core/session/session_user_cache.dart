import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

const sessionUserKey = 'session_user';

class SessionUserCache {
  const SessionUserCache(this._prefs);

  final SharedPreferences _prefs;

  UserMe? read() {
    final raw = _prefs.getString(sessionUserKey);
    if (raw == null) return null;
    try {
      final user = UserMe.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      final username = user.username;
      return username == null || username.isEmpty ? null : user;
    } on Object {
      return null;
    }
  }

  Future<void> write(UserMe user) =>
      _prefs.setString(sessionUserKey, jsonEncode(user.toJson()));

  Future<void> clear() => _prefs.remove(sessionUserKey);
}

final sessionUserCacheProvider = Provider<SessionUserCache>(
  (ref) => SessionUserCache(ref.watch(sharedPreferencesProvider)),
);
