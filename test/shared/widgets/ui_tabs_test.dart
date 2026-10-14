import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';

import 'test_app.dart';

class _Host extends StatefulWidget {
  const _Host({required this.variant, required this.onIndex});

  final UiTabsVariant variant;
  final ValueChanged<int> onIndex;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return UiTabs(
      variant: widget.variant,
      tabs: const [
        UiTab(label: 'Overview'),
        UiTab(label: 'Activity', count: 3),
        UiTab(label: 'Settings'),
      ],
      selectedIndex: _index,
      onChanged: (index) {
        setState(() => _index = index);
        widget.onIndex(index);
      },
    );
  }
}

void main() {
  for (final variant in UiTabsVariant.values) {
    testWidgets('${variant.name} tabs change selection and report index', (
      tester,
    ) async {
      final indices = <int>[];
      await tester.pumpWidget(
        testApp(
          home: _Host(variant: variant, onIndex: indices.add),
        ),
      );

      expect(find.text('Activity'), findsOneWidget);
      if (variant == UiTabsVariant.segmented) {
        expect(find.text('3'), findsNothing);
      } else {
        expect(find.text('3'), findsOneWidget);
      }

      await tester.tap(find.text('Activity'));
      await tester.pump();
      await tester.tap(find.text('Settings'));
      await tester.pump();

      expect(indices, [1, 2]);
    });
  }

  testWidgets('pill tabs scale down instead of overflowing a narrow width', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: SizedBox(
          width: 160,
          child: UiTabs(
            variant: UiTabsVariant.pill,
            selectedIndex: 0,
            onChanged: (_) {},
            tabs: const [
              UiTab(label: 'Alpha', count: 1),
              UiTab(label: 'Beta', count: 2),
              UiTab(label: 'Gamma', count: 3),
              UiTab(label: 'Delta', count: 4),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
