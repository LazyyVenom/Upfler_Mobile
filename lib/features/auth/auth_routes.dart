import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/features/auth/screens/signup_screen.dart';

const loginPath = '/login';
const signupPath = '/signup';

String authSwitchPath(String path, String? from) {
  return Uri(
    path: path,
    queryParameters: from == null ? null : {'from': from},
  ).toString();
}

final List<RouteBase> authRoutes = [
  GoRoute(
    path: loginPath,
    builder: (context, state) =>
        LoginScreen(from: state.uri.queryParameters['from']),
  ),
  GoRoute(
    path: signupPath,
    builder: (context, state) => SignupScreen(
      from: state.uri.queryParameters['from'],
      initialUsername: state.uri.queryParameters['username'],
    ),
  ),
];
