import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_profile_picker.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_studio_sheet.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

const _savedLoadout = {
  'skinTone': 'peach',
  'headShape': 'classic',
  'hairStyle': 'trainer',
  'hairColor': 'brown',
  'eyes': 'trainer',
  'eyeColor': 'dark',
  'eyebrows': 'neutral',
  'mouth': 'smile',
  'facialHair': 'none',
  'headwear': 'none',
  'headwearColor': 'red',
  'glasses': 'none',
  'glassesColor': 'black',
  'accessory': 'none',
  'shirtColor': 'navy',
  'background': 'none',
  'bgColor': null,
  'aura': 'none',
};

final _manifestBody = {
  'items_by_slot': {
    'hairStyle': [
      _item('trainer', 'hairStyle', 'Classic', 'FREE', 0, true),
      _item('spiky', 'hairStyle', 'Spiky', 'LEVEL', 5, false),
    ],
  },
};

Map<String, dynamic> _item(
  String slug,
  String slot,
  String name,
  String tier,
  int required,
  bool unlocked,
) {
  return {
    'slug': slug,
    'slot': slot,
    'name': name,
    'tier': tier,
    'required_value': required,
    'color_channel': null,
    'is_unlocked': unlocked,
  };
}

FakeResponderAdapter _adapter({(int, Object?) Function(String method)? onPut}) {
  return FakeResponderAdapter((options) {
    final path = options.path;
    if (path == '/avatars/manifest') return (200, _manifestBody);
    if (path == '/avatars/me' && options.method == 'GET') {
      return (200, {'loadout': _savedLoadout, 'svg_data': '', 'version': 1});
    }
    if (path == '/avatars/me' && options.method == 'PUT') {
      return onPut?.call(options.method) ??
          (200, {'loadout': _savedLoadout, 'svg_data': '', 'version': 2});
    }
    return (404, {'detail': 'Not found'});
  });
}

Future<void> _pumpStudio(
  WidgetTester tester,
  FakeResponderAdapter adapter,
) async {
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('ravi'),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        builder: (context, child) => UiToastHost(child: child!),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => showAvatarStudio(context),
                child: const Text('Open studio'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Open studio'));
  await tester.pumpAndSettle();
}

Map<String, dynamic> _putBody(FakeResponderAdapter adapter) {
  final put = adapter.requests.lastWhere((r) => r.method == 'PUT');
  return Map<String, dynamic>.from(put.data as Map);
}

void main() {
  group('AvatarStudioSheet', () {
    testWidgets('renders manifest items with their locked state', (
      tester,
    ) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);

      expect(find.text('Custom Pixel Avatar'), findsOneWidget);
      expect(find.textContaining('Saved avatar applies'), findsNothing);
      expect(find.text('Save Avatar'), findsOneWidget);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();

      expect(find.text('Classic'), findsOneWidget);
      expect(find.text('Spiky'), findsOneWidget);
      expect(find.text('LVL 5'), findsOneWidget);
    });

    testWidgets('a locked item cannot be selected and shows its lock reason', (
      tester,
    ) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Spiky'), warnIfMissed: false);
      await tester.pump();

      expect(find.text('Unlocks when you reach Level 5.'), findsOneWidget);

      await tester.tap(find.text('Save Avatar'));
      await tester.pumpAndSettle();

      final loadout = _putBody(adapter)['loadout'] as Map<String, dynamic>;
      expect(loadout['hairStyle'], 'trainer');
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('save puts the loadout and its svg data to /avatars/me', (
      tester,
    ) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);

      await tester.tap(find.text('Save Avatar'));
      await tester.pumpAndSettle();

      final put = adapter.requests.lastWhere((r) => r.method == 'PUT');
      expect(put.path, '/avatars/me');
      final body = _putBody(adapter);
      final expected = PixelAvatarConfig.fromJson(_savedLoadout);
      expect(body['loadout'], expected.toJson());
      expect(body['svg_data'], avatarDataUri(expected));
      expect(find.text('Save Avatar'), findsNothing);
    });

    testWidgets('cancel dismisses the sheet without saving', (tester) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Custom Pixel Avatar'), findsNothing);
      expect(find.text('Open studio'), findsOneWidget);
      expect(adapter.requests.where((r) => r.method == 'PUT'), isEmpty);
    });

    testWidgets('a failed save shows the server error as a toast', (
      tester,
    ) async {
      final adapter = _adapter(
        onPut: (_) => (422, {'detail': 'Unknown item: hairStyle/spiky'}),
      );
      await _pumpStudio(tester, adapter);

      await tester.tap(find.text('Save Avatar'));
      await tester.pumpAndSettle();

      expect(find.text('Unknown item: hairStyle/spiky'), findsOneWidget);
      expect(find.text('Save Avatar'), findsOneWidget);
    });
  });

  group('AvatarProfilePicker', () {
    testWidgets('tapping the avatar opens the studio', (tester) async {
      final adapter = _adapter();
      final overrides = await testOverrides(adapter: adapter);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...overrides,
            currentUsernameProvider.overrideWithValue('ravi'),
          ],
          child: MaterialApp(
            theme: themeFor(Brightness.light, AccentId.indigo),
            builder: (context, child) => UiToastHost(child: child!),
            home: const Scaffold(
              body: Padding(
                padding: EdgeInsets.all(16),
                child: AvatarProfilePicker(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Save Avatar'), findsNothing);
      await tester.tap(find.bySemanticsLabel('ravi').first);
      await tester.pumpAndSettle();

      expect(find.text('Save Avatar'), findsOneWidget);
    });
  });
}
