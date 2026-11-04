import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/pets/pets_routes.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/features/treasure/treasure_routes.dart';
import 'package:upfler_mobile/features/you/screens/settings_screen.dart';

GoRoute settingsRoute() => GoRoute(
  path: 'settings',
  builder: (context, state) => const SettingsScreen(),
  routes: [treasuresRoute(), petsRoute(), savedRoute()],
);
