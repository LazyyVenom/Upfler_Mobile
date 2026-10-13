import 'package:flutter_riverpod/misc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/api/api_client_provider.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

List<Override> appOverrides(SharedPreferences prefs) => [
  sharedPreferencesProvider.overrideWithValue(prefs),
  dioProvider.overrideWith((ref) => ref.watch(apiClientProvider).dio),
];
