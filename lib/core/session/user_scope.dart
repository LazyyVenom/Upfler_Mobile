import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/session/session_user_cache.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';

const _userStorageKeys = [
  focusTimerStorageKey,
  focusStopwatchStorageKey,
  sessionUserKey,
];

Future<void> resetUserScopedState() async {
  final prefs = await SharedPreferences.getInstance();
  await Future.wait([for (final key in _userStorageKeys) prefs.remove(key)]);
}
