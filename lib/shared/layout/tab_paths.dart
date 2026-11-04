import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

const feedPath = '/feed';
const todayPath = '/today';
const focusPath = '/focus';
const youPath = '/you';

const tabRootPaths = [feedPath, todayPath, focusPath, youPath];

String tabRootOf(String location) {
  for (final root in tabRootPaths) {
    if (location == root || location.startsWith('$root/')) {
      return root;
    }
  }
  return feedPath;
}

String tabPath(BuildContext context, String subPath) {
  String location;
  try {
    location = GoRouterState.of(context).matchedLocation;
  } catch (_) {
    location = GoRouter.maybeOf(context)?.state.uri.path ?? '';
  }
  return '${tabRootOf(location)}/$subPath';
}

String todayTabPath(String tab) =>
    Uri(path: todayPath, queryParameters: {'tab': tab}).toString();
