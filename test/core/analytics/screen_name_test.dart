import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/screen_name.dart';

void main() {
  test('keeps static paths', () {
    expect(screenNameFor('/feed/search'), '/feed/search');
    expect(
      screenNameFor('/you/settings/appearance'),
      '/you/settings/appearance',
    );
    expect(screenNameFor('/'), '/');
  });

  test('normalizes route templates', () {
    expect(screenNameFor('/feed/posts/:post_id'), '/feed/posts/:id');
    expect(screenNameFor('/today/habits/:habit_id'), '/today/habits/:id');
    expect(screenNameFor('/feed/users/:username'), '/feed/users/:username');
    expect(
      screenNameFor('/feed/users/:username/followers'),
      '/feed/users/:username/followers',
    );
  });

  test('strips concrete ids and usernames', () {
    expect(
      screenNameFor('/feed/posts/3f2b8c1e-9a4d-4e6f-8b2a-1c3d5e7f9a0b'),
      '/feed/posts/:id',
    );
    expect(screenNameFor('/p/42'), '/p/:id');
    expect(screenNameFor('/feed/users/anubhav'), '/feed/users/:username');
    expect(
      screenNameFor('/feed/users/anubhav/following?tab=x'),
      '/feed/users/:username/following',
    );
  });

  test('returns null for empty names', () {
    expect(screenNameFor(null), isNull);
    expect(screenNameFor('  '), isNull);
  });
}
