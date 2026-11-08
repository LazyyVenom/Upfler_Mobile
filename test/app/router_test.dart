import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';

void main() {
  String? go(SessionStatus status, String location) =>
      sessionRedirect(status, Uri.parse(location));

  String? legacy(String location) => legacyRedirect(Uri.parse(location));

  group('legacy paths', () {
    const cases = {
      '/': '/feed',
      '/home': '/feed',
      '/habits': '/today?tab=habits',
      '/habits/create': '/today?tab=habits&create=1',
      '/tasks': '/today?tab=tasks',
      '/timer': '/focus',
      '/progress': '/you?tab=progress',
      '/learnings': '/you?tab=learnings',
      '/you/progress': '/you?tab=progress',
      '/you/learnings': '/you?tab=learnings',
      '/pets': '/you/settings/pets',
      '/treasure': '/you/settings/treasures',
      '/treasures': '/you/settings/treasures',
      '/notifications': '/feed/notifications',
      '/saved': '/feed/saved',
      '/users/ada': '/feed/users/ada',
      '/u/ada': '/feed/users/ada',
      '/u/ada/followers': '/feed/users/ada/followers',
      '/u/ada/following': '/feed/users/ada/following',
      '/posts/42': '/feed/posts/42',
      '/h/tpl-1': '/today/habits/tpl-1',
      '/h/tpl-1?user=ada': '/today/habits/tpl-1?user=ada',
    };
    for (final entry in cases.entries) {
      test('${entry.key} redirects to ${entry.value}', () {
        expect(legacy(entry.key), entry.value);
      });
    }

    test('new paths, public posts and auth pages are left alone', () {
      for (final path in [
        '/feed',
        '/feed/notifications',
        '/today?tab=tasks',
        '/focus',
        '/you',
        '/you/settings/pets',
        '/p/123',
        '/l/123',
        '/login',
        '/splash',
        '/dev/ui-kit',
      ]) {
        expect(legacy(path), isNull, reason: path);
      }
    });
  });

  group('session', () {
    test('restoring parks on the splash and remembers the target', () {
      expect(go(SessionStatus.restoring, '/today'), '/splash?from=%2Ftoday');
      expect(go(SessionStatus.restoring, '/splash'), isNull);
    });

    test('signed out users are sent to login with the target', () {
      expect(go(SessionStatus.signedOut, '/today'), '/login?from=%2Ftoday');
      expect(go(SessionStatus.signedOut, '/feed'), '/login');
      expect(
        go(SessionStatus.signedOut, '/splash?from=%2Fyou'),
        '/login?from=%2Fyou',
      );
      expect(go(SessionStatus.signedOut, '/login'), isNull);
      expect(go(SessionStatus.signedOut, '/p/123'), isNull);
      expect(go(SessionStatus.signedOut, '/l/123'), isNull);
      expect(go(SessionStatus.signedOut, '/splash?from=%2Fl%2F123'), '/l/123');
      expect(go(SessionStatus.signedOut, '/splash?from=%2Fp%2F123'), '/p/123');
      expect(
        go(SessionStatus.signedOut, '/feed/learnings/123'),
        '/login?from=%2Ffeed%2Flearnings%2F123',
      );
    });

    test('signed in users leave auth pages for the target or feed', () {
      expect(go(SessionStatus.signedIn, '/login'), '/feed');
      expect(go(SessionStatus.signedIn, '/login?from=%2Fyou'), '/you');
      expect(go(SessionStatus.signedIn, '/splash?from=%2Ffocus'), '/focus');
      expect(go(SessionStatus.signedIn, '/today'), isNull);
    });

    test('signed in users open shared posts inside the feed tab', () {
      expect(go(SessionStatus.signedIn, '/p/123'), '/feed/posts/123');
    });

    test('signed in users open shared learnings inside the feed tab', () {
      expect(go(SessionStatus.signedIn, '/l/123'), '/feed/learnings/123');
      expect(go(SessionStatus.signedIn, '/l/123/extra'), isNull);
    });
  });

  group('appRedirect', () {
    String? app(SessionStatus status, String location) =>
        appRedirect(status, Uri.parse(location));

    test('legacy paths redirect before the session check', () {
      expect(app(SessionStatus.signedIn, '/home'), '/feed');
      expect(app(SessionStatus.signedOut, '/home'), '/feed');
      expect(app(SessionStatus.signedOut, '/feed'), '/login');
    });

    test('a legacy target after login lands on the new location', () {
      final afterLogin = app(SessionStatus.signedIn, '/login?from=%2Fpets');
      expect(afterLogin, '/pets');
      expect(app(SessionStatus.signedIn, afterLogin!), '/you/settings/pets');
    });
  });

  group('route table', () {
    late GoRouter router;

    setUp(() {
      router = GoRouter(initialLocation: '/feed', routes: appRoutes());
    });

    tearDown(() => router.dispose());

    for (final path in [
      '/feed',
      '/feed/notifications',
      '/feed/saved',
      '/feed/posts/42',
      '/feed/users/ada',
      '/feed/users/ada/followers',
      '/feed/users/ada/following',
      '/today',
      '/today/templates',
      '/today/jar',
      '/today/habits/tpl-1',
      '/today/users/ada',
      '/focus',
      '/focus/habits/tpl-1',
      '/you',
      '/you/settings',
      '/you/settings/pets',
      '/you/settings/treasures',
      '/you/settings/saved',
      '/you/settings/profile',
      '/you/settings/timezone',
      '/you/settings/appearance',
      '/you/settings/notifications',
      '/you/users/ada',
      '/you/users/ada/followers',
      '/you/posts/42',
      '/p/42',
      '/l/42',
      '/feed/learnings/42',
      '/today/learnings/42',
      '/focus/learnings/42',
      '/you/learnings/42',
      '/login',
      '/splash',
    ]) {
      test('$path resolves', () {
        final match = router.configuration.findMatch(Uri.parse(path));
        expect(match.isError, isFalse);
        expect(match.isNotEmpty, isTrue);
        expect(match.uri.path, path);
      });
    }

    test('every legacy target resolves', () {
      for (final path in [
        '/home',
        '/habits',
        '/tasks',
        '/timer',
        '/progress',
        '/learnings',
        '/pets',
        '/treasures',
        '/notifications',
        '/saved',
        '/u/ada',
        '/posts/1',
        '/h/tpl-1',
      ]) {
        final target = Uri.parse(legacy(path)!);
        final match = router.configuration.findMatch(target);
        expect(match.isError, isFalse, reason: path);
      }
    });
  });

  test('every tab branch gets its own screen observer', () {
    final created = <NavigatorObserver>[];
    final shell = tabShellRoute(
      observer: () {
        final observer = NavigatorObserver();
        created.add(observer);
        return observer;
      },
    );
    final branchObservers = [
      for (final branch in shell.branches) ...?branch.observers,
    ];
    expect(branchObservers, hasLength(shell.branches.length));
    expect(branchObservers.toSet(), hasLength(shell.branches.length));
    expect(branchObservers, created);
  });

  test('branches have no observers without analytics', () {
    final shell = tabShellRoute(observer: () => null);
    for (final branch in shell.branches) {
      expect(branch.observers, isEmpty);
    }
  });
}
