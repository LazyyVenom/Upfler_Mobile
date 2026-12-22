import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/progress/widgets/custom_progress_sheet.dart';

import '../../../support/fake_responder_adapter.dart';
import '../progress_fixtures.dart';

FakeResponderAdapter _adapter() => FakeResponderAdapter((options) {
  if (options.path == '/progress-trackers' && options.method == 'POST') {
    return (200, trackerJson);
  }
  if (options.path == '/progress-trackers' && options.method == 'GET') {
    return (200, [trackerJson]);
  }
  if (options.path == '/tracker-units') return (200, <Object?>[]);
  return (404, {'detail': 'not found'});
});

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    await scopedApp(
      adapter: adapter,
      home: const Scaffold(
        body: SingleChildScrollView(child: CustomProgressForm()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('sends private publishing_type by default', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);

    await tester.enterText(find.byType(TextField).first, 'Books');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final post = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect((post.json as Map)['publishing_type'], 'PRIVATE');
  });

  testWidgets('sends the chosen visibility', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);

    await tester.enterText(find.byType(TextField).first, 'Books');
    await tester.tap(find.text('Friends'));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final post = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect((post.json as Map)['publishing_type'], 'FRIENDS');
  });

  testWidgets('the unit field keeps an accessible name', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(tester, _adapter());

    final field = find.byWidgetPredicate(
      (w) => w is TextField && w.controller?.text == 'Chapters',
    );
    expect(tester.getSemantics(field).label, contains('Unit'));

    await tester.enterText(field, 'Pages');
    await tester.enterText(find.byType(TextField).first, 'Books');
    await tester.pump();
    expect(find.text('Pages'), findsOneWidget);
    handle.dispose();
  });
}
