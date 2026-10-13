import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/data/habit_templates_repository.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_template_create.dart';

import '../../../support/fake_responder_adapter.dart';

const _templateId = '6b1c8f2e-4a5d-4f0e-9d2a-1f2e3d4c5b6a';
const _categoryId = '0a1b2c3d-0000-4000-8000-00000000000c';
const _unitId = '0f8d1c2a-1111-4a2b-8c3d-000000000001';

const _templateJson = {
  'id': _templateId,
  'category_name': 'Health',
  'name': 'Drink water',
  'icon_url': null,
  'habit_type': 'POSITIVE',
  'unit_name': 'Glass',
  'unit_abbreviation': 'gl',
};

Map<String, dynamic> _page(List<Object> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 20,
  'pages': 1,
};

void main() {
  group('HabitTemplatesRepository', () {
    test('fetch gets /habits/templates with filters and pages', () async {
      final adapter = FakeResponderAdapter.json(_page([_templateJson]));
      final repo = HabitTemplatesRepository(buildFakeDio(adapter));

      final page = await repo.fetch(
        categoryId: _categoryId,
        searchQuery: 'water',
        page: 1,
        size: 20,
      );

      expect(adapter.last.method, 'GET');
      expect(adapter.last.path, '/habits/templates');
      expect(adapter.last.queryParameters, {
        'category_id': _categoryId,
        'search_query': 'water',
        'page': 1,
        'size': 20,
      });
      expect(page.total, 1);
      expect(page.items.single.categoryName, 'Health');
      expect(page.items.single.habitType, HabitType.positive);
      expect(page.items.single.iconUrl, isNull);
      expect(page.items.single.unitAbbreviation, 'gl');
    });

    test('fetch without filters sends no query parameters', () async {
      final adapter = FakeResponderAdapter.json(_page([]));
      final repo = HabitTemplatesRepository(buildFakeDio(adapter));

      final page = await repo.fetch();

      expect(adapter.last.queryParameters, isEmpty);
      expect(page.items, isEmpty);
    });

    test('create posts the template and parses the created template', () async {
      final adapter = FakeResponderAdapter.json({
        'id': _templateId,
        'category_id': _categoryId,
        'name': 'Read',
        'icon_id': null,
        'habit_type': 'NEUTRAL',
        'is_approved': false,
        'unit_id': _unitId,
      });
      final repo = HabitTemplatesRepository(buildFakeDio(adapter));

      final created = await repo.create(
        const HabitTemplateCreate(
          categoryId: _categoryId,
          name: 'Read',
          unitId: _unitId,
          habitType: HabitType.neutral,
        ),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.path, '/habits/templates');
      expect(adapter.last.data, {
        'category_id': _categoryId,
        'name': 'Read',
        'icon_id': null,
        'habit_type': 'NEUTRAL',
        'unit_id': _unitId,
      });
      expect(created.isApproved, isFalse);
      expect(created.habitType, HabitType.neutral);
    });

    test('fetchMine gets /habits/templates/me with paging', () async {
      final adapter = FakeResponderAdapter.json(_page([_templateJson]));
      final repo = HabitTemplatesRepository(buildFakeDio(adapter));

      final page = await repo.fetchMine(page: 2, size: 10);

      expect(adapter.last.path, '/habits/templates/me');
      expect(adapter.last.queryParameters, {'page': 2, 'size': 10});
      expect(page.items.single.id, _templateId);
    });

    test('fetchOne gets /habits/templates/{template_id}', () async {
      final adapter = FakeResponderAdapter.json(_templateJson);
      final repo = HabitTemplatesRepository(buildFakeDio(adapter));

      final template = await repo.fetchOne(_templateId);

      expect(adapter.last.path, '/habits/templates/$_templateId');
      expect(template.name, 'Drink water');
      expect(template.unitName, 'Glass');
    });
  });
}
