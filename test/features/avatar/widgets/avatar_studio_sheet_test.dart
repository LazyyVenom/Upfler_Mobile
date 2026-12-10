import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';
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
      _item('trainer', 'hairStyle', 'Classic'),
      _item('spiky', 'hairStyle', 'Spiky'),
    ],
  },
};

Map<String, dynamic> _item(String slug, String slot, String name) {
  return {'slug': slug, 'slot': slot, 'name': name, 'color_channel': null};
}

FakeResponderAdapter _adapter({
  (int, Object?) Function(String method)? onPut,
  Map<String, Object?> manifest = const {},
  Map<String, Object?> loadout = _savedLoadout,
}) {
  return FakeResponderAdapter((options) {
    final path = options.path;
    if (path == '/avatars/manifest') {
      return (200, manifest.isEmpty ? _manifestBody : manifest);
    }
    if (path == '/avatars/me' && options.method == 'GET') {
      return (200, {'loadout': loadout, 'svg_data': '', 'version': 1});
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
  FakeResponderAdapter adapter, {
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size * 3;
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
    testWidgets('renders manifest items', (tester) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);

      expect(find.text('Custom Pixel Avatar'), findsOneWidget);
      expect(find.textContaining('Saved avatar applies'), findsNothing);
      expect(find.text('Save'), findsOneWidget);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();

      expect(find.text('Classic'), findsOneWidget);
      expect(find.text('Spiky'), findsOneWidget);
    });

    testWidgets('any manifest item can be selected and saved', (tester) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Spiky'));
      await tester.pump();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final loadout = _putBody(adapter)['loadout'] as Map<String, dynamic>;
      expect(loadout['hairStyle'], 'spiky');
    });

    testWidgets('every category lays out without overflow on a small phone', (
      tester,
    ) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter, size: const Size(320, 568));

      for (final label in [
        'Expression',
        'Hair',
        'Hats',
        'Outfit',
        'Backdrop',
        'Face',
      ]) {
        await tester.tap(find.text(label).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: label);
      }
    });

    testWidgets('swiping the panel moves between categories', (tester) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);
      expect(find.text('Skin Tone'), findsOneWidget);

      await tester.fling(find.text('Head Shape'), const Offset(-300, 0), 1000);
      await tester.pumpAndSettle();

      expect(find.text('Skin Tone'), findsNothing);
      expect(find.text('Eye Color'), findsOneWidget);

      await tester.fling(find.text('Eye Color'), const Offset(300, 0), 1000);
      await tester.pumpAndSettle();

      expect(find.text('Skin Tone'), findsOneWidget);
    });

    testWidgets('reset restores the saved avatar', (tester) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Spiky'));
      await tester.pump();

      await tester.tap(find.text('Reset'));
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final loadout = _putBody(adapter)['loadout'] as Map<String, dynamic>;
      expect(loadout['hairStyle'], 'trainer');
    });

    testWidgets('save puts the loadout and its svg data to /avatars/me', (
      tester,
    ) async {
      final adapter = _adapter();
      await _pumpStudio(tester, adapter);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final put = adapter.requests.lastWhere((r) => r.method == 'PUT');
      expect(put.path, '/avatars/me');
      final body = _putBody(adapter);
      final expected = PixelAvatarConfig.fromJson(_savedLoadout);
      expect(body['loadout'], expected.toJson());
      expect(body['svg_data'], avatarDataUri(expected));
      expect(find.text('Save'), findsNothing);
    });

    testWidgets('shows the feminine options with the website labels', (
      tester,
    ) async {
      final adapter = _adapter(manifest: {'items_by_slot': <String, Object>{}});
      await _pumpStudio(tester, adapter);

      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();
      for (final label in [
        'Long',
        'Waves',
        'Ponytail',
        'Top Bun',
        'Bob',
        'Braids',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }

      await tester.tap(find.text('Hats'));
      await tester.pumpAndSettle();
      expect(find.text('Bow'), findsOneWidget);
      expect(find.text('Flower'), findsOneWidget);

      await tester.tap(find.text('Expression'));
      await tester.pumpAndSettle();
      for (final label in ['Sweet', 'Glam', 'Radiant']) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
    });

    testWidgets('the glam preset saves lashes and lipstick', (tester) async {
      final adapter = _adapter(manifest: {'items_by_slot': <String, Object>{}});
      await _pumpStudio(tester, adapter);
      await tester.tap(find.text('Expression'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Glam'));
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final loadout = _putBody(adapter)['loadout'] as Map<String, dynamic>;
      expect(loadout['eyes'], 'lashes');
      expect(loadout['eyebrows'], 'neutral');
      expect(loadout['mouth'], 'lipstick');
    });

    testWidgets('choosing a feminine hairstyle clears facial hair', (
      tester,
    ) async {
      final adapter = _adapter(
        manifest: {'items_by_slot': <String, Object>{}},
        loadout: {..._savedLoadout, 'facialHair': 'beard'},
      );
      await _pumpStudio(tester, adapter);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ponytail'));
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final loadout = _putBody(adapter)['loadout'] as Map<String, dynamic>;
      expect(loadout['hairStyle'], 'ponytail');
      expect(loadout['facialHair'], 'none');
    });

    testWidgets('switching between feminine hairstyles keeps facial hair', (
      tester,
    ) async {
      final adapter = _adapter(
        manifest: {'items_by_slot': <String, Object>{}},
        loadout: {
          ..._savedLoadout,
          'hairStyle': 'bob',
          'facialHair': 'mustache',
        },
      );
      await _pumpStudio(tester, adapter);
      await tester.tap(find.text('Hair'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Braids'));
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final loadout = _putBody(adapter)['loadout'] as Map<String, dynamic>;
      expect(loadout['hairStyle'], 'braids');
      expect(loadout['facialHair'], 'mustache');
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

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Unknown item: hairStyle/spiky'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
    });
  });
}
