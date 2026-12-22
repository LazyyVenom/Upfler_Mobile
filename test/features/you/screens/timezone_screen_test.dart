import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/screens/timezone_screen.dart';
import 'package:upfler_mobile/features/you/widgets/searchable_picker_field.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../you_test_support.dart';

Future<FakeResponderAdapter> _pump(
  WidgetTester tester, {
  int status = 200,
}) async {
  final adapter = FakeResponderAdapter(
    (options) => (
      status,
      status == 200
          ? {...meJson, 'timezone': 'Asia/Tokyo'}
          : {'detail': 'nope'},
    ),
  );
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        sessionProvider.overrideWith(
          () => FakeSession(SessionState.signedIn(testUser())),
        ),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        builder: (context, child) => UiToastHost(child: child!),
        home: const TimezoneScreen(),
      ),
    ),
  );
  await tester.pump();
  return adapter;
}

void _pick(WidgetTester tester, String value) {
  tester
      .widget<SearchablePickerField>(find.byType(SearchablePickerField))
      .onChanged(value);
}

void main() {
  testWidgets('saves only the timezone', (tester) async {
    final adapter = await _pump(tester);
    _pick(tester, 'Asia/Tokyo');
    await tester.pump(const Duration(milliseconds: 100));

    final writes = adapter.requests.where((r) => r.method != 'GET').toList();
    expect(writes, hasLength(1));
    expect(requestPath(writes.single.path), contains('/users/me'));
    expect(writes.single.json, {'timezone': 'Asia/Tokyo'});
  });

  testWidgets('shows a time zone error on failure', (tester) async {
    await _pump(tester, status: 500);
    _pick(tester, 'Asia/Tokyo');
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('nope'), findsOneWidget);
  });

  testWidgets('the field keeps a spoken label without a visible one', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester);

    expect(find.text('Timezone'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Timezone\\n')), findsOneWidget);
    semantics.dispose();
  });
}
