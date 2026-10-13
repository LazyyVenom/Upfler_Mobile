import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';

import '../../../support/fake_responder_adapter.dart';

const _listPage = {
  'items': [
    {
      'username': 'grace',
      'name': 'Grace Hopper',
      'avatar_url': null,
      'you_follow': true,
      'follows_you': false,
    },
  ],
  'total': 1,
  'page': 3,
  'size': 20,
  'pages': 3,
};

void main() {
  group('FollowRepository', () {
    test('follow sends PUT to the target username', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = FollowRepository(buildFakeDio(adapter));

      await repo.follow('grace');

      expect(adapter.last.method, 'PUT');
      expect(adapter.last.uri.path, '/users/me/following/grace');
    });

    test('unfollow sends DELETE to the target username', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = FollowRepository(buildFakeDio(adapter));

      await repo.unfollow('grace');

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.uri.path, '/users/me/following/grace');
    });

    test('fetchFollowers gets the followers page and parses items', () async {
      final adapter = FakeResponderAdapter.json(_listPage);
      final repo = FollowRepository(buildFakeDio(adapter));

      final page = await repo.fetchFollowers('ada', page: 3);

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users/ada/followers');
      expect(adapter.last.uri.queryParameters, {'page': '3', 'size': '20'});
      expect(page.page, 3);
      expect(page.items.single.username, 'grace');
      expect(page.items.single.youFollow, isTrue);
      expect(page.items.single.followsYou, isFalse);
    });

    test('fetchFollowing gets the following page and parses items', () async {
      final adapter = FakeResponderAdapter.json(_listPage);
      final repo = FollowRepository(buildFakeDio(adapter));

      final page = await repo.fetchFollowing('ada', size: 10);

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users/ada/following');
      expect(adapter.last.uri.queryParameters, {'page': '1', 'size': '10'});
      expect(page.items.single.name, 'Grace Hopper');
    });
  });
}
