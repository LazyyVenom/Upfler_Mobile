import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

GoRoute nativeRoute({
  required String path,
  required GoRouterWidgetBuilder builder,
  List<RouteBase> routes = const <RouteBase>[],
  GoRouterRedirect? redirect,
}) => GoRoute(
  path: path,
  redirect: redirect,
  routes: routes,
  pageBuilder: (context, state) => MaterialPage<void>(
    key: state.pageKey,
    name: state.name ?? state.fullPath ?? state.path,
    arguments: state.extra,
    restorationId: state.pageKey.value,
    child: builder(context, state),
  ),
);
