import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/api/api_client.dart';
import 'package:upfler_mobile/core/api/network_status.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return createApiClient(
    baseUrl: Env.apiBaseUrl,
    storage: ref.watch(tokenStorageProvider),
    onAuthFailure: () => ref.read(sessionProvider.notifier).handleAuthFailure(),
    analytics: ref.watch(analyticsProvider),
    onOnline: () => ref.read(networkStatusProvider.notifier).reportOnline(),
    onOffline: () => ref.read(networkStatusProvider.notifier).reportOffline(),
  );
});
