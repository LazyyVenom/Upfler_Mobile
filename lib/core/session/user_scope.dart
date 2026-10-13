import 'package:shared_preferences/shared_preferences.dart';

final _resets = <void Function()>{};

const _userStorageKeys = [
  'upfler-focus-timer',
  'upfler-focus-stopwatch',
  'upfler-focus-pending',
];

void registerUserScopedReset(void Function() reset) {
  _resets.add(reset);
}

Future<void> resetUserScopedState() async {
  for (final reset in List.of(_resets)) {
    reset();
  }
  final prefs = await SharedPreferences.getInstance();
  for (final key in _userStorageKeys) {
    await prefs.remove(key);
  }
}
