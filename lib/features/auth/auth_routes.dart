import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

const loginPath = '/login';
const signupPath = '/signup';

final List<RouteBase> authRoutes = [
  nativeRoute(
    path: loginPath,
    builder: (context, state) => const LoginScreen(),
  ),
  GoRoute(
    path: signupPath,
    redirect: (context, state) => Uri(
      path: loginPath,
      queryParameters: state.uri.queryParameters.isEmpty
          ? null
          : state.uri.queryParameters,
    ).toString(),
  ),
];
