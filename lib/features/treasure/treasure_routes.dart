import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/treasure/screens/treasure_screen.dart';

final List<RouteBase> treasureShellRoutes = [
  GoRoute(
    path: '/treasures',
    builder: (context, state) => const TreasureScreen(),
  ),
];
