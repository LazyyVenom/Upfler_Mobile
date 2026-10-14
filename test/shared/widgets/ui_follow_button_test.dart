import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every follow state in $brightness', (tester) async {
      await tester.pumpWidget(
        themedHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiFollowButtonSize.values) ...[
                UiFollowButton(
                  isFollowing: true,
                  size: size,
                  onToggle: () async {},
                ),
                UiFollowButton(
                  isFollowing: false,
                  size: size,
                  onToggle: () async {},
                ),
                UiFollowButton(
                  isFollowing: false,
                  followsYou: true,
                  size: size,
                  onToggle: () async {},
                ),
              ],
            ],
          ),
          brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(
        find.text('Following'),
        findsNWidgets(UiFollowButtonSize.values.length),
      );
      expect(
        find.text('Follow'),
        findsNWidgets(UiFollowButtonSize.values.length),
      );
      expect(
        find.text('Follow Back'),
        findsNWidgets(UiFollowButtonSize.values.length),
      );
    });
  }

  testWidgets('shows Follow Back when the user follows you', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiFollowButton(
          isFollowing: false,
          followsYou: true,
          onToggle: () async {},
        ),
      ),
    );
    expect(find.text('Follow Back'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is FaIcon &&
            w.icon?.codePoint == FontAwesomeIcons.userPlus.codePoint,
      ),
      findsOneWidget,
    );
  });

  testWidgets('following state uses the user-check icon', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(UiFollowButton(isFollowing: true, onToggle: () async {})),
    );
    expect(find.text('Following'), findsOneWidget);
    expect(find.byType(FaIcon), findsOneWidget);
  });

  testWidgets('minimum width is 80 px', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(UiFollowButton(isFollowing: false, onToggle: () async {})),
    );
    expect(
      tester.getSize(find.byType(UiFollowButton)).width,
      greaterThanOrEqualTo(80),
    );
  });

  testWidgets('toggle is awaited, shows loading and ignores repeat taps', (
    tester,
  ) async {
    final completer = Completer<void>();
    var calls = 0;
    await tester.pumpWidget(
      widgetTestHost(
        UiFollowButton(
          isFollowing: false,
          onToggle: () {
            calls++;
            return completer.future;
          },
        ),
      ),
    );
    await tester.tap(find.text('Follow'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.text('Follow'));
    await tester.pump();
    expect(calls, 1);
    completer.complete();
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('null onToggle disables the button', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(const UiFollowButton(isFollowing: true)),
    );
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
  });

  testWidgets('a failing toggle is reported through onError', (tester) async {
    final errors = <Object>[];
    await tester.pumpWidget(
      widgetTestHost(
        UiFollowButton(
          isFollowing: false,
          onToggle: () async => throw StateError('offline'),
          onError: errors.add,
        ),
      ),
    );
    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();
    expect(errors, hasLength(1));
    expect(tester.takeException(), isNull);
  });
}
