import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/near/screens/near_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

const _habitQuery = 'habit';

GoRoute nearRoute() => nativeRoute(
  path: 'near',
  builder: (context, state) =>
      NearScreen(habitId: state.uri.queryParameters[_habitQuery]),
);

String nearSubPath({String? habitId}) => Uri(
  path: 'near',
  queryParameters: habitId == null ? null : {_habitQuery: habitId},
).toString();
