import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/layout/bottom_nav_item.dart';
import 'package:upfler_mobile/shared/layout/side_bar_item.dart';

import '../widgets/widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('bottom nav label is not underlined in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          Row(
            children: [
              BottomNavItem(
                title: 'Habits',
                icon: FontAwesomeIcons.repeat,
                active: true,
                onTap: () {},
              ),
            ],
          ),
          brightness: brightness,
        ),
      );
      final paragraph = tester.renderObject<RenderParagraph>(
        find.text('Habits'),
      );
      expect(paragraph.text.style?.decoration, TextDecoration.none);
    });
  }

  testWidgets('side bar label is not underlined', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        SizedBox(
          width: 240,
          child: SideBarItem(
            title: 'Habits',
            icon: FontAwesomeIcons.repeat,
            active: false,
            onTap: () {},
          ),
        ),
      ),
    );
    final paragraph = tester.renderObject<RenderParagraph>(find.text('Habits'));
    expect(paragraph.text.style?.decoration, TextDecoration.none);
  });
}
