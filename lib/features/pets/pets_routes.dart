import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/pets/screens/pets_screen.dart';

GoRoute petsRoute() =>
    GoRoute(path: 'pets', builder: (context, state) => const PetsScreen());
