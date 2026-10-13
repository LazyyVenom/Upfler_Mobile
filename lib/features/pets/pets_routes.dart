import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/pets/screens/pets_screen.dart';

final List<RouteBase> petsShellRoutes = [
  GoRoute(path: '/pets', builder: (context, state) => const PetsScreen()),
];
