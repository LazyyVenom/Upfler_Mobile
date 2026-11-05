import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/api/api_client.dart';
import 'package:upfler_mobile/core/api/api_client_provider.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

import 'fake_watch_bridge.dart';
import 'in_memory_token_storage.dart';

Future<List<Override>> testOverrides({
  required HttpClientAdapter adapter,
  TokenStorage? storage,
  WatchBridge? watchBridge,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final tokens = storage ?? InMemoryTokenStorage();
  return [
    sharedPreferencesProvider.overrideWithValue(prefs),
    tokenStorageProvider.overrideWithValue(tokens),
    watchBridgeProvider.overrideWithValue(
      watchBridge ?? RecordingWatchBridge(),
    ),
    apiClientProvider.overrideWith(
      (ref) => createApiClient(
        baseUrl: 'https://api.test',
        storage: tokens,
        adapter: adapter,
        onAuthFailure: () =>
            ref.read(sessionProvider.notifier).handleAuthFailure(),
        analytics: ref.watch(analyticsProvider),
      ),
    ),
    dioProvider.overrideWith((ref) => ref.watch(apiClientProvider).dio),
  ];
}
