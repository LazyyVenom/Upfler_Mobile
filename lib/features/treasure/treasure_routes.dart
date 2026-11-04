import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/treasure/screens/treasure_screen.dart';

GoRoute treasuresRoute() => GoRoute(
  path: 'treasures',
  builder: (context, state) => const TreasureScreen(),
);
