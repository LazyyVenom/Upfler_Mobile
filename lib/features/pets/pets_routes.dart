import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/pets/screens/pets_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute petsRoute() =>
    nativeRoute(path: 'pets', builder: (context, state) => const PetsScreen());
