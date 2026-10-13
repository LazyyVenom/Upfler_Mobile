import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/bookmarks/models/bookmark_target.dart';

import '../../../support/fake_stream_adapter.dart';

const _targetId = '77777777-0000-4000-8000-000000000001';

void main() {
  group('BookmarksRepository', () {
    test('fetchBookmarks sends the target type and paging params and parses the page', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({
          'items': [
            {
              'id': '88888888-0000-4000-8000-000000000001',
              'target_type': 'POST',
              'target_id': '6f1c2a3e-0000-4000-8000-000000000001',
              'created_at': '2026-10-10T19:45:00Z',
              'title': 'Week 3 streak',
              'content': 'Hit my reading goal again.',
              'author': {
                'username': 'asha',
                'name': 'Asha Rao',
                'avatar_url': 'https://cdn.test/a.png',
              },
              'category_name': null,
            },
            {
              'id': '88888888-0000-4000-8000-000000000002',
              'target_type': 'HABIT_TEMPLATE',
              'target_id': _targetId,
              'created_at': '2026-10-09T07:00:00Z',
              'title': 'Drink water',
              'content': null,
              'author': null,
              'category_name': 'Health',
            },
          ],
          'total': 2,
          'page': 1,
          'size': 50,
          'pages': 1,
        }),
      );
      final repo = BookmarksRepository(fakeDio(adapter));

      final page = await repo.fetchBookmarks(
        type: BookmarkTarget.post,
        page: 1,
        size: 50,
      );

      final req = adapter.requests.single;
      expect(req.options.method, 'GET');
      expect(req.options.uri.path, '/bookmarks');
      expect(req.options.uri.queryParameters, {
        'type': 'POST',
        'page': '1',
        'size': '50',
      });
      expect(page.total, 2);
      expect(page.pages, 1);
      expect(page.items[0].targetType, BookmarkTarget.post);
      expect(page.items[0].author!.avatarUrl, 'https://cdn.test/a.png');
      expect(page.items[1].targetType, BookmarkTarget.habitTemplate);
      expect(page.items[1].targetId, _targetId);
      expect(page.items[1].author, isNull);
      expect(page.items[1].categoryName, 'Health');
    });

    test('fetchBookmarks omits type when no target is given', () async {
      final adapter = FakeStreamAdapter(
        body: jsonEncode({
          'items': <Object>[],
          'total': 0,
          'page': 1,
          'size': 50,
          'pages': 0,
        }),
      );
      final repo = BookmarksRepository(fakeDio(adapter));

      final page = await repo.fetchBookmarks();

      expect(adapter.requests.single.options.uri.queryParameters, {
        'page': '1',
        'size': '50',
      });
      expect(page.items, isEmpty);
    });

    test('addBookmark sends PUT to the target path', () async {
      final adapter = FakeStreamAdapter(statusCode: 204);
      final repo = BookmarksRepository(fakeDio(adapter));

      await repo.addBookmark(BookmarkTarget.habitTemplate, _targetId);

      final req = adapter.requests.single;
      expect(req.options.method, 'PUT');
      expect(req.options.uri.path, '/bookmarks/HABIT_TEMPLATE/$_targetId');
    });

    test('removeBookmark sends DELETE to the target path', () async {
      final adapter = FakeStreamAdapter(statusCode: 204);
      final repo = BookmarksRepository(fakeDio(adapter));

      await repo.removeBookmark(BookmarkTarget.post, _targetId);

      final req = adapter.requests.single;
      expect(req.options.method, 'DELETE');
      expect(req.options.uri.path, '/bookmarks/POST/$_targetId');
    });
  });
}
