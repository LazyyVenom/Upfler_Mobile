import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

const _id = 'a1b2c3d4-e5f6-4a7b-8c9d-0e1f2a3b4c5d';

Map<String, dynamic> _learningJson() => {
  'title': 'Compound interest',
  'takeaway': 'Small consistent steps add up',
  'category': null,
  'id': _id,
  'user_id': '99999999-8888-4777-8666-555555555555',
  'created_at': '2026-10-10T07:00:00Z',
  'updated_at': '2026-10-11T07:00:00Z',
  'rewards': null,
};

void main() {
  test('learning added for the previous account does not appear for the new account', () async {
    final postSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'POST') {
        if (!postSent.isCompleted) postSent.complete();
        await gate.future;
        return (200, _learningJson());
      }
      return (
        200,
        {'items': [], 'total': 0, 'page': 1, 'size': 100, 'pages': 1},
      );
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        switchableUsername,
      ],
    );
    addTearDown(container.dispose);
    await container.read(learningsProvider.future);

    final adding = container
        .read(learningsProvider.notifier)
        .add(
          const LearningCreate(
            title: 'Compound interest',
            takeaway: 'Small consistent steps add up',
          ),
        );
    await postSent.future;
    switchAccount(container, 'bob');
    await container.read(learningsProvider.future);
    gate.complete();
    await adding;

    expect(container.read(learningsProvider).requireValue, isEmpty);
  });
}
