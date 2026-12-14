import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/bootstrap.dart';
import 'package:upfler_mobile/app/error_widget.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_config.dart';
import 'package:upfler_mobile/core/analytics/posthog_analytics.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

Future<void> main() async {
  Env.ensureSecureApiBaseUrl();
  WidgetsFlutterBinding.ensureInitialized();
  installFailureErrorWidget();
  final analytics = startAnalytics(AnalyticsConfig.fromEnvironment());
  final prefs = await SharedPreferences.getInstance();
  await clearSecureStorageOnFreshInstall(prefs);
  final app = ProviderScope(
    overrides: [
      ...appOverrides(prefs),
      analyticsProvider.overrideWithValue(analytics),
    ],
    child: const UpflerApp(),
  );
  runApp(analytics.enabled ? ReplayRoot(child: app) : app);
  WidgetsBinding.instance.addPostFrameCallback((_) => initTimeZones());
}
