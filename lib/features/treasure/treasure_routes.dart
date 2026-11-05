import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/treasure/screens/treasure_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute treasuresRoute() => nativeRoute(
  path: 'treasures',
  builder: (context, state) => const TreasureScreen(),
);
