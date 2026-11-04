import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

Widget _app(Widget home) => MaterialApp(
  theme: buildAppTheme(UiColors.dark(), Brightness.dark),
  home: home,
);

Finder _fa(FaIconData icon) => find.byWidgetPredicate(
  (w) => w is FaIcon && w.icon?.codePoint == icon.codePoint,
);

void main() {
  testWidgets('UiAppBar shows back only when a route can pop', (tester) async {
    await tester.pumpWidget(
      _app(
        const UiPage(
          appBar: UiAppBar(title: 'Root'),
          body: SizedBox(),
        ),
      ),
    );
    expect(_fa(FontAwesomeIcons.chevronLeft), findsNothing);

    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const UiPage(
                    appBar: UiAppBar(title: 'Child'),
                    body: SizedBox(),
                  ),
                ),
              ),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(_fa(FontAwesomeIcons.chevronLeft), findsOneWidget);
    await tester.tap(_fa(FontAwesomeIcons.chevronLeft));
    await tester.pumpAndSettle();
    expect(find.text('Child'), findsNothing);
  });

  testWidgets('UiAppBar large renders title and actions', (tester) async {
    await tester.pumpWidget(
      _app(
        UiPage(
          appBar: UiAppBar(
            title: 'Feed',
            large: true,
            actions: [
              UiIconAction(
                icon: FontAwesomeIcons.bell,
                onTap: () {},
                semanticLabel: 'Bell',
              ),
            ],
          ),
          body: const SizedBox(),
        ),
      ),
    );
    expect(find.text('Feed'), findsOneWidget);
    expect(_fa(FontAwesomeIcons.bell), findsOneWidget);
  });

  testWidgets('UiSwipeRow fires onComplete on right fling, onDelete on left', (
    tester,
  ) async {
    var completed = 0;
    var deleted = 0;
    await tester.pumpWidget(
      _app(
        UiSwipeRow(
          onComplete: () => completed++,
          onDelete: () => deleted++,
          child: const SizedBox(height: 60, child: Text('row')),
        ),
      ),
    );
    await tester.fling(find.text('row'), const Offset(400, 0), 2000);
    await tester.pumpAndSettle();
    expect(completed, 1);
    expect(deleted, 0);
    expect(find.text('row'), findsOneWidget);

    await tester.fling(find.text('row'), const Offset(-400, 0), 2000);
    await tester.pumpAndSettle();
    expect(completed, 1);
    expect(deleted, 1);
  });

  testWidgets('UiIconAction shows dot only when badgeCount > 0', (
    tester,
  ) async {
    const dot = ValueKey('ui-icon-action-dot');
    var taps = 0;
    Widget build(int? count) => _app(
      UiIconAction(
        icon: FontAwesomeIcons.bell,
        onTap: () => taps++,
        badgeCount: count,
        semanticLabel: 'Bell',
      ),
    );
    await tester.pumpWidget(build(null));
    expect(find.byKey(dot), findsNothing);
    await tester.pumpWidget(build(0));
    expect(find.byKey(dot), findsNothing);
    await tester.pumpWidget(build(3));
    expect(find.byKey(dot), findsOneWidget);
    await tester.tap(_fa(FontAwesomeIcons.bell));
    expect(taps, 1);
  });

  testWidgets('UiHabitRing taps, long-presses and marks done', (tester) async {
    var taps = 0;
    var holds = 0;
    Widget build({required bool done}) => _app(
      Scaffold(
        body: Center(
          child: UiHabitRing(
            icon: FontAwesomeIcons.bookOpen,
            label: 'Read',
            progress: 0.5,
            done: done,
            onTap: () => taps++,
            onLongPress: () => holds++,
          ),
        ),
      ),
    );
    await tester.pumpWidget(build(done: false));
    expect(find.text('Read'), findsOneWidget);
    expect(_fa(FontAwesomeIcons.check), findsNothing);
    await tester.tap(find.byType(UiHabitRing));
    await tester.longPress(find.byType(UiHabitRing));
    expect(taps, 1);
    expect(holds, 1);
    await tester.pumpWidget(build(done: true));
    expect(_fa(FontAwesomeIcons.check), findsOneWidget);
  });

  testWidgets('UiSettingsGroup renders items and handles taps', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      _app(
        UiSettingsGroup(
          label: 'Account',
          items: [
            UiSettingsItem(
              icon: FontAwesomeIcons.user,
              title: 'Profile',
              trailing: 'Edit',
              onTap: () => tapped = true,
            ),
            const UiSettingsItem(
              icon: FontAwesomeIcons.trash,
              title: 'Delete',
              destructive: true,
            ),
          ],
        ),
      ),
    );
    expect(find.text('ACCOUNT'), findsOneWidget);
    await tester.tap(find.text('Profile'));
    expect(tapped, isTrue);
  });

  testWidgets('UiSettingsGroup pins trailing values to the right edge', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: UiSettingsGroup(
            items: [
              UiSettingsItem(
                icon: FontAwesomeIcons.gem,
                title: 'Treasures',
                trailing: '5',
                onTap: () {},
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.bookmark,
                title: 'Saved',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
    final chevrons = _fa(FontAwesomeIcons.chevronRight);
    final first = tester.getTopRight(chevrons.at(0)).dx;
    final second = tester.getTopRight(chevrons.at(1)).dx;
    expect(first, second);
    final value = tester.getTopRight(find.text('5')).dx;
    expect(
      value,
      greaterThan(tester.getSize(find.byType(Scaffold)).width * 0.8),
    );
  });

  testWidgets('skeletons render without overflow at 320px', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _app(
        const SingleChildScrollView(
          child: Column(
            children: [
              UiSkeletonList(rows: 3),
              UiSkeletonPost(),
              UiSkeletonRingRow(),
              UiSkeletonProfileHeader(),
              UiSkeletonGrid(count: 6),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
