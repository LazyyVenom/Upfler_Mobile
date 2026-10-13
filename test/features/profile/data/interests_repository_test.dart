import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/profile/data/interests_repository.dart';

import '../../../support/fake_http_adapter.dart';

const _categoryId = '0b5f3c1e-6a2d-4b8e-9f10-2c7d8e9a1b2c';

const _pageJson = {
  'items': [
    {
      'id': _categoryId,
      'name': 'Fitness',
      'icon_url': 'https://cdn.test/fitness.svg',
      'description': 'Movement and training',
    },
  ],
  'total': 1,
  'page': 1,
  'size': 100,
  'pages': 1,
};

void main() {
  group('InterestsRepository', () {
    test(
      'fetchCategories gets the catalog page and parses categories',
      () async {
        final adapter = FakeHttpAdapter(json: _pageJson);
        final repo = InterestsRepository(fakeDio(adapter));

        final page = await repo.fetchCategories();

        expect(adapter.last.method, 'GET');
        expect(adapter.last.uri.path, '/categories');
        expect(adapter.last.uri.queryParameters, {'page': '1', 'size': '100'});
        expect(page.total, 1);
        expect(page.items.single.id, _categoryId);
        expect(page.items.single.name, 'Fitness');
        expect(page.items.single.iconUrl, 'https://cdn.test/fitness.svg');
        expect(page.items.single.description, 'Movement and training');
      },
    );

    test('fetchMyInterests gets the current user interests', () async {
      final adapter = FakeHttpAdapter(
        json: {
          'items': [
            {
              'id': _categoryId,
              'name': 'Fitness',
              'icon_url': 'https://cdn.test/fitness.svg',
              'description': null,
            },
          ],
          'total': 1,
          'page': 2,
          'size': 50,
          'pages': 2,
        },
      );
      final repo = InterestsRepository(fakeDio(adapter));

      final page = await repo.fetchMyInterests(page: 2, size: 50);

      expect(adapter.last.method, 'GET');
      expect(adapter.last.uri.path, '/users/interests/me');
      expect(adapter.last.uri.queryParameters, {'page': '2', 'size': '50'});
      expect(page.pages, 2);
      expect(page.items.single.description, isNull);
    });

    test('addInterest posts to the category path', () async {
      final adapter = FakeHttpAdapter(
        status: 201,
        json: {
          'id': _categoryId,
          'name': 'Fitness',
          'icon_url': 'https://cdn.test/fitness.svg',
        },
      );
      final repo = InterestsRepository(fakeDio(adapter));

      await repo.addInterest(_categoryId);

      expect(adapter.last.method, 'POST');
      expect(adapter.last.uri.path, '/users/interests/$_categoryId');
      expect(adapter.last.data, isNull);
    });

    test('removeInterest deletes the category path', () async {
      final adapter = FakeHttpAdapter(status: 204);
      final repo = InterestsRepository(fakeDio(adapter));

      await repo.removeInterest(_categoryId);

      expect(adapter.last.method, 'DELETE');
      expect(adapter.last.uri.path, '/users/interests/$_categoryId');
    });
  });
}
