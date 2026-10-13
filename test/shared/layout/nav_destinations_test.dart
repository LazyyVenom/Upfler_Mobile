import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/layout/nav_destinations.dart';

void main() {
  test('primary destinations are the bottom tabs in order', () {
    expect(
      [for (final d in primaryNavDestinations) d.shortTitle],
      ['Home', 'Habits', 'Tasks', 'Timer', 'You'],
    );
  });

  test('remaining destinations live under More', () {
    expect(
      [for (final d in moreNavDestinations) d.title],
      ['Notifications', 'Saved', 'Progress', 'Learnings', 'Pets', 'Treasures'],
    );
  });

  test('every sidebar destination has a unique absolute path', () {
    final paths = [for (final d in navDestinations) d.path];
    expect(paths.toSet().length, paths.length);
    for (final path in paths) {
      expect(path.startsWith('/'), isTrue);
    }
    expect(paths, isNot(contains('/leaderboards')));
  });

  test('only notifications shows the unread count', () {
    expect(
      [
        for (final d in navDestinations)
          if (d.showsUnreadCount) d.path,
      ],
      [notificationsPath],
    );
  });

  test('matchesLocation matches the path and its sub-routes only', () {
    expect(matchesLocation('/habits', '/habits'), isTrue);
    expect(matchesLocation('/habits/42', '/habits'), isTrue);
    expect(matchesLocation('/habitsx', '/habits'), isFalse);
    expect(matchesLocation('/tasks', '/habits'), isFalse);
    expect(matchesLocation('/', '/home'), isFalse);
  });
}
