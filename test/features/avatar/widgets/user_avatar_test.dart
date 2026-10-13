import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_seed.dart';
import 'package:upfler_mobile/features/avatar/widgets/markup_avatar_painter.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar_painter.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

const _svgSrc =
    'data:image/svg+xml;utf8,'
    '${'<svg viewBox="0 0 32 32"><rect width="32" height="32" fill="#064e3b"/></svg>'}';

Finder _painted<T extends CustomPainter>() {
  return find.byWidgetPredicate(
    (widget) => widget is CustomPaint && widget.painter is T,
  );
}

Future<void> _pump(WidgetTester tester, Widget child) {
  return tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(UiColors.light(), Brightness.light),
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  testWidgets('falls back to UP initials with no source at all', (
    tester,
  ) async {
    await _pump(tester, const UserAvatar());
    expect(find.text('UP'), findsOneWidget);
    expect(_painted<PixelAvatarPainter>(), findsNothing);
  });

  testWidgets(
    'uses the first letters of two name parts when the source fails',
    (tester) async {
      await _pump(
        tester,
        const UserAvatar(src: 'nope', name: 'ada lovelace', username: 'bob'),
      );
      expect(find.text('AL'), findsOneWidget);
    },
  );

  testWidgets(
    'uses the first two characters of a single name part when the source fails',
    (tester) async {
      await _pump(tester, const UserAvatar(src: 'nope', name: 'ada'));
      expect(find.text('AD'), findsOneWidget);
    },
  );

  testWidgets(
    'uses the name as the seed for a pixel avatar when no src is given',
    (tester) async {
      await _pump(tester, const UserAvatar(name: 'ada lovelace'));
      expect(_painted<PixelAvatarPainter>(), findsOneWidget);
      expect(find.text('AL'), findsNothing);
    },
  );

  testWidgets('uses the username for initials when name is empty', (
    tester,
  ) async {
    await _pump(tester, const UserAvatar(name: '', username: 'bob'));
    expect(_painted<PixelAvatarPainter>(), findsOneWidget);
    expect(find.text('BO'), findsNothing);
  });

  testWidgets('shows initials for an unusable svg source', (tester) async {
    await _pump(
      tester,
      const UserAvatar(
        src: 'data:image/svg+xml;utf8,not-an-svg',
        name: 'Ada Lovelace',
      ),
    );
    expect(find.text('AL'), findsOneWidget);
    expect(_painted<MarkupAvatarPainter>(), findsNothing);
  });

  testWidgets('renders an svg source avatar_url', (tester) async {
    await _pump(tester, const UserAvatar(src: _svgSrc, name: 'Ada Lovelace'));
    expect(_painted<MarkupAvatarPainter>(), findsOneWidget);
    expect(find.text('AL'), findsNothing);
  });

  testWidgets('prefers src over a pixel config', (tester) async {
    await _pump(
      tester,
      const UserAvatar(
        src: _svgSrc,
        config: PixelAvatarConfig(hairStyle: HairStyle.buzz),
      ),
    );
    expect(_painted<MarkupAvatarPainter>(), findsOneWidget);
    expect(_painted<PixelAvatarPainter>(), findsNothing);
  });

  testWidgets('draws the pixel config when there is no src', (tester) async {
    await _pump(
      tester,
      const UserAvatar(config: PixelAvatarConfig(hairStyle: HairStyle.buzz)),
    );
    expect(_painted<PixelAvatarPainter>(), findsOneWidget);
  });

  testWidgets('derives a deterministic pixel avatar from the username', (
    tester,
  ) async {
    await _pump(tester, const UserAvatar(username: 'ada'));
    final painter = tester
        .widget<CustomPaint>(_painted<PixelAvatarPainter>())
        .painter!;
    expect(
      (painter as PixelAvatarPainter).config,
      deterministicAvatarConfig('ada'),
    );
  });

  testWidgets('uses the size constants', (tester) async {
    await _pump(tester, const UserAvatar(size: AvatarSize.lg, name: 'Ada'));
    expect(tester.getSize(find.byType(UserAvatar)), const Size(64, 64));
  });

  testWidgets('calls onTap when pressed', (tester) async {
    var taps = 0;
    await _pump(tester, UserAvatar(name: 'Ada', onTap: () => taps++));
    await tester.tap(find.byType(UserAvatar));
    expect(taps, 1);
  });
}
