import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/widgets/post_markdown_body.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';

import '../../../shared/widgets/test_app.dart';

Future<void> _pump(WidgetTester tester, String data) async {
  tester.view.physicalSize =
      const Size(375, 667) * tester.view.devicePixelRatio;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    testApp(
      brightness: Brightness.dark,
      home: Padding(
        padding: const EdgeInsets.all(16),
        child: PostMarkdownBody(data: data),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

final _bullets = find.byKey(const ValueKey('post-markdown-bullet'));

void main() {
  testWidgets('renders bullet lists as dots aligned with their text', (
    tester,
  ) async {
    await _pump(
      tester,
      'Intro\n\n- Refactored feed retrieval query\n'
      '- Added composite B-Tree index on `(post_id, user_id)` so the feed '
      'query stays fast even with very long lines of wrapped text\n'
      '- Benchmark improved',
    );
    expect(tester.takeException(), isNull);
    expect(_bullets, findsNWidgets(3));
    expect(find.byType(UiCheckbox), findsNothing);

    final textLeft = tester
        .getTopLeft(find.text('Refactored feed retrieval query'))
        .dx;
    final third = tester.getTopLeft(find.text('Benchmark improved')).dx;
    expect(third, textLeft);
    for (var i = 0; i < 3; i++) {
      final dot = tester.getRect(_bullets.at(i));
      expect(dot.width, dot.height);
      expect(dot.right, lessThan(textLeft));
    }
    final firstLine = tester.getRect(
      find.text('Refactored feed retrieval query'),
    );
    final firstDot = tester.getCenter(_bullets.first).dy;
    expect(firstDot, greaterThan(firstLine.top));
    expect(firstDot, lessThan(firstLine.bottom));
  });

  testWidgets('renders numbered and nested lists', (tester) async {
    await _pump(
      tester,
      '1. First step\n2. Second step\n   - Nested detail\n3. Third step',
    );
    expect(tester.takeException(), isNull);
    expect(find.text('1.'), findsOneWidget);
    expect(find.text('2.'), findsOneWidget);
    expect(find.text('3.'), findsOneWidget);
    expect(_bullets, findsOneWidget);
    final parent = tester.getTopLeft(find.text('Second step')).dx;
    final nested = tester.getTopLeft(find.text('Nested detail')).dx;
    expect(nested, greaterThan(parent));
    expect(
      tester.getTopLeft(find.text('First step')).dx,
      tester.getTopLeft(find.text('Third step')).dx,
    );
  });

  testWidgets('renders task lists as unsquished read-only checkboxes', (
    tester,
  ) async {
    await _pump(tester, '- [x] Shipped it\n- [ ] Write tests\n- Plain item');
    expect(tester.takeException(), isNull);
    final boxes = find.byType(UiCheckbox);
    expect(boxes, findsNWidgets(2));
    expect(tester.widget<UiCheckbox>(boxes.first).value, isTrue);
    expect(tester.widget<UiCheckbox>(boxes.last).value, isFalse);
    final visual = find.descendant(
      of: boxes.first,
      matching: find.byType(AnimatedContainer),
    );
    final size = tester.getSize(visual);
    expect(size.width, size.height);
    final checkedLeft = tester.getTopLeft(find.text('Shipped it')).dx;
    expect(tester.getTopLeft(find.text('Plain item')).dx, checkedLeft);
    expect(tester.getRect(visual).right, lessThan(checkedLeft));
  });

  testWidgets('never loads remote images and shows alt text instead', (
    tester,
  ) async {
    await _pump(
      tester,
      'Look ![tracking pixel](https://attacker.test/x.png) here\n\n'
      '![](https://attacker.test/y.png)\n\n'
      '[![linked badge](https://attacker.test/z.png)](https://attacker.test)',
    );
    expect(tester.takeException(), isNull);
    expect(find.byType(Image), findsNothing);
    expect(find.text('tracking pixel'), findsOneWidget);
    expect(find.text('linked badge'), findsOneWidget);
    expect(find.textContaining('attacker'), findsNothing);
  });

  testWidgets('keeps single line breaks', (tester) async {
    await _pump(tester, 'First line\nSecond line\n\nNew paragraph');
    expect(find.text('First line\nSecond line'), findsOneWidget);
    expect(find.text('New paragraph'), findsOneWidget);
  });
}
