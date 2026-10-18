import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void usePhone402Viewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(402 * 3, 874 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void expectTwoLineTitle(WidgetTester tester, String title) {
  final paragraph = tester.renderObject<RenderParagraph>(find.text(title));
  final lines = TextPainter(
    text: paragraph.text,
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: paragraph.size.width);
  expect(lines.computeLineMetrics(), hasLength(2));
  expect(paragraph.didExceedMaxLines, isFalse);
}
