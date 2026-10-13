import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/bootstrap.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initTimeZones();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(overrides: appOverrides(prefs), child: const UpflerApp()),
  );
}
