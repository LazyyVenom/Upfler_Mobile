import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/progress/screens/progress_screen.dart';

GoRoute progressRoute() => GoRoute(
  path: 'progress',
  builder: (context, state) => const ProgressScreen(),
);
