import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_underline_tabs.dart';

import 'widget_test_host.dart';

class _Harness extends StatefulWidget {
  const _Harness({super.key, this.initial = 0, this.underline = false});

  final int initial;
  final bool underline;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  late int index = widget.initial;
  final drag = ValueNotifier<double>(0);

  @override
  void dispose() {
    drag.dispose();
    super.dispose();
  }

  void _select(int value) => setState(() => index = value);

  @override
  Widget build(BuildContext context) {
    final labels = ['One', 'Two', 'Three'];
    return MaterialApp(
      theme: themeFor(Brightness.light, AccentId.indigo),
      home: Scaffold(
        body: UiSwipeTabs(
          index: index,
          count: labels.length,
          drag: drag,
          onChanged: _select,
          child: ListView(
            children: [
              if (widget.underline)
                UiUnderlineTabs<int>(
                  fill: true,
                  drag: drag,
                  activeValue: index,
                  onChanged: _select,
                  tabs: [
                    for (var i = 0; i < labels.length; i++)
                      UiUnderlineTab(value: i, label: labels[i]),
                  ],
                )
              else
                UiSegmentedToggle<int>(
                  drag: drag,
                  activeValue: index,
                  onChanged: _select,
                  options: [
                    for (var i = 0; i < labels.length; i++)
                      UiSegmentedOption(value: i, label: labels[i]),
                  ],
                ),
              UiSwipeSlide(
                child: SizedBox(
                  height: 400,
                  child: Center(child: Text('Page $index')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

double _thumbLeft(WidgetTester tester) =>
    tester.getTopLeft(find.byKey(const ValueKey('ui-segmented-thumb'))).dx;

void main() {
  testWidgets('swiping left moves to the next tab', (tester) async {
    await tester.pumpWidget(const _Harness());
    expect(find.text('Page 0'), findsOneWidget);

    await tester.fling(find.text('Page 0'), const Offset(-300, 0), 1200);
    await tester.pumpAndSettle();

    expect(find.text('Page 1'), findsOneWidget);
  });

  testWidgets('swiping right moves to the previous tab', (tester) async {
    await tester.pumpWidget(const _Harness(initial: 2));

    await tester.fling(find.text('Page 2'), const Offset(300, 0), 1200);
    await tester.pumpAndSettle();

    expect(find.text('Page 1'), findsOneWidget);
  });

  testWidgets('a short slow drag springs back', (tester) async {
    await tester.pumpWidget(const _Harness());

    await tester.timedDrag(
      find.text('Page 0'),
      const Offset(-40, 0),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();

    expect(find.text('Page 0'), findsOneWidget);
    expect(
      tester.getCenter(find.text('Page 0')).dx,
      tester.getCenter(find.byType(Scaffold)).dx,
    );
  });

  testWidgets('swiping past the first or last tab does nothing', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness());
    await tester.fling(find.text('Page 0'), const Offset(300, 0), 1200);
    await tester.pumpAndSettle();
    expect(find.text('Page 0'), findsOneWidget);

    await tester.pumpWidget(const _Harness(key: ValueKey('last'), initial: 2));
    await tester.pumpAndSettle();
    await tester.fling(find.text('Page 2'), const Offset(-300, 0), 1200);
    await tester.pumpAndSettle();
    expect(find.text('Page 2'), findsOneWidget);
  });

  testWidgets('drags starting at the left edge are left to the back gesture', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness(initial: 1));
    final y = tester.getCenter(find.text('Page 1')).dy;

    await tester.flingFrom(Offset(4, y), const Offset(300, 0), 1200);
    await tester.pumpAndSettle();

    expect(find.text('Page 1'), findsOneWidget);
  });

  testWidgets('the segmented thumb follows the finger mid-drag', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness());
    final start = _thumbLeft(tester);

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Page 0')),
    );
    await gesture.moveBy(const Offset(-20, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-300, 0));
    await tester.pumpAndSettle();

    final mid = _thumbLeft(tester);
    expect(mid, greaterThan(start));
    expect(find.text('Page 0'), findsOneWidget);
    expect(tester.getCenter(find.text('Page 0')).dx, lessThan(400));

    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('Page 1'), findsOneWidget);
    expect(_thumbLeft(tester), greaterThan(mid));
  });

  testWidgets('tapping a segment slides the thumb and switches content', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness());
    final start = _thumbLeft(tester);

    await tester.tap(find.text('Three'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    final midway = _thumbLeft(tester);
    await tester.pumpAndSettle();
    final end = _thumbLeft(tester);

    expect(midway, greaterThan(start));
    expect(midway, lessThan(end));
    expect(find.text('Page 2'), findsOneWidget);
  });

  testWidgets('underline indicator moves with a swipe', (tester) async {
    await tester.pumpWidget(const _Harness(underline: true));
    final indicator = find.byKey(const ValueKey('ui-underline-indicator'));
    final start = tester.getTopLeft(indicator).dx;

    await tester.fling(find.text('Page 0'), const Offset(-300, 0), 1200);
    await tester.pumpAndSettle();

    expect(find.text('Page 1'), findsOneWidget);
    expect(tester.getTopLeft(indicator).dx, greaterThan(start));
  });

  testWidgets('UiSwipeSlide outside a swipe area renders its child', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(const UiSwipeSlide(child: Text('alone'))),
    );
    expect(find.text('alone'), findsOneWidget);
  });
}
