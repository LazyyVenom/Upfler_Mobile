import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habit_templates_repository.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';

import '../../../support/fake_responder_adapter.dart';

const _starter = (categoryId: null, searchQuery: null);

Future<void> _load(
  ProviderContainer container,
  HabitTemplateQuery query,
) async {
  final sub = container.listen(habitTemplateSearchProvider(query), (_, _) {});
  try {
    await container.read(habitTemplateSearchProvider(query).future);
  } on Object {
    return;
  } finally {
    sub.close();
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test('a failed starter load is retried, a successful one is kept', () async {
    var fail = true;
    final adapter = FakeResponderAdapter(
      (_) => fail
          ? (500, {'detail': 'down'})
          : (
              200,
              {
                'items': <Object>[],
                'total': 0,
                'page': 1,
                'size': 50,
                'pages': 1,
              },
            ),
    );
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        currentUsernameProvider.overrideWithValue('demo'),
        habitTemplatesRepositoryProvider.overrideWithValue(
          HabitTemplatesRepository(buildFakeDio(adapter)),
        ),
      ],
    );

    await _load(container, _starter);
    expect(adapter.requests, hasLength(1));

    fail = false;
    await _load(container, _starter);
    expect(adapter.requests, hasLength(2));

    await _load(container, _starter);
    expect(adapter.requests, hasLength(2));

    await _load(container, (categoryId: 'c1', searchQuery: null));
    await _load(container, (categoryId: 'c1', searchQuery: null));
    expect(adapter.requests, hasLength(4));
  });
}
