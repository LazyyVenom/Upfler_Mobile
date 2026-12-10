import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_shapes.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar_painter.dart';

Future<ByteData> _renderBytes(
  WidgetTester tester,
  PixelAvatarConfig config,
) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, 32, 32));
  PixelAvatarPainter(config: config).paint(canvas, const Size(32, 32));
  final picture = recorder.endRecording();
  final image = await tester.runAsync(() => picture.toImage(32, 32));
  final bytes = await tester.runAsync(
    () => image!.toByteData(format: ui.ImageByteFormat.rawRgba),
  );
  return bytes!;
}

String _hexAt(ByteData bytes, int x, int y) {
  final offset = (y * 32 + x) * 4;
  return [
    for (var channel = 0; channel < 3; channel++)
      bytes.getUint8(offset + channel).toRadixString(16).padLeft(2, '0'),
  ].join();
}

String _hex(Color color) =>
    (color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0');

int _alphaAt(ByteData bytes, int x, int y) =>
    bytes.getUint8((y * 32 + x) * 4 + 3);

bool _insidePolygon(String points, double px, double py) {
  final xy = [
    for (final pair in points.split(' '))
      [for (final n in pair.split(',')) double.parse(n)],
  ];
  var inside = false;
  for (var i = 0, j = xy.length - 1; i < xy.length; j = i++) {
    final (xi, yi, xj, yj) = (xy[i][0], xy[i][1], xy[j][0], xy[j][1]);
    if ((yi > py) != (yj > py) && px < (xj - xi) * (py - yi) / (yj - yi) + xi) {
      inside = !inside;
    }
  }
  return inside;
}

List<String?> _expectedOpaqueCells(PixelAvatarConfig config) {
  final cells = List<String?>.filled(32 * 32, null);
  void paintCells(int x, int y, int w, int h, String? fill) {
    for (var cy = y; cy < y + h; cy++) {
      for (var cx = x; cx < x + w; cx++) {
        if (cx >= 0 && cx < 32 && cy >= 0 && cy < 32) {
          cells[cy * 32 + cx] = fill;
        }
      }
    }
  }

  for (final shape in buildAvatarShapes(config)) {
    switch (shape) {
      case AvatarRect(:final x, :final y, :final w, :final h, :final fill):
        paintCells(x, y, w, h, shape.opacity == null ? fill.substring(1) : '?');
      case AvatarGroup(:final rects):
        for (final (x, y, w, h) in rects) {
          paintCells(x, y, w, h, '?');
        }
      case AvatarPolygon(:final points, :final fill):
        for (var cy = 0; cy < 32; cy++) {
          for (var cx = 0; cx < 32; cx++) {
            if (_insidePolygon(points, cx + 0.5, cy + 0.5)) {
              cells[cy * 32 + cx] = fill.substring(1);
            }
          }
        }
    }
  }
  return cells;
}

const _referenceRenders = [
  (
    config: {
      'skinTone': 'tan',
      'headShape': 'round',
      'hairStyle': 'curly',
      'hairColor': 'golden',
      'eyes': 'cool',
      'eyeColor': 'oceanBlue',
      'eyebrows': 'intense',
      'mouth': 'smirk',
      'facialHair': 'lightBeard',
      'headwear': 'headphones',
      'headwearColor': 'gold',
      'glasses': 'retroRound',
      'glassesColor': 'neon',
      'accessory': 'earring',
      'shirtColor': 'purple',
      'background': 'sunset',
      'bgColor': '#7c2d12',
      'aura': 'sparkles',
    },
    samples: [
      (6, 2, '0c0805'),
      (23, 2, '0c0805'),
      (20, 3, 'fef3c7'),
      (17, 4, 'fef3c7'),
      (13, 5, '0c0805'),
      (8, 6, 'f5ba31'),
      (25, 6, 'f5ba31'),
      (20, 7, 'f5ba31'),
      (14, 8, 'f5ba31'),
      (7, 9, '0c0805'),
      (24, 9, '0c0805'),
      (17, 10, '0c0805'),
      (8, 11, 'f5ba31'),
      (25, 11, '0c0805'),
      (14, 12, 'dfa375'),
      (3, 13, 'f59e0b'),
      (20, 13, '615e5d'),
      (9, 14, 'ffffff'),
      (26, 14, 'f59e0b'),
      (15, 15, '0c0805'),
      (4, 16, 'fef3c7'),
      (21, 16, '615e5d'),
      (10, 17, '615e5d'),
      (27, 17, 'fef3c7'),
      (16, 18, 'f5ba31'),
      (5, 19, 'f59e0b'),
      (22, 19, 'dfa375'),
      (11, 20, 'dfa375'),
      (28, 20, 'f59e0b'),
      (17, 21, 'dfa375'),
      (8, 22, '0c0805'),
      (25, 22, '0c0805'),
      (10, 24, '0c0805'),
      (16, 25, 'dfa375'),
      (11, 27, '8b5cf6'),
      (12, 28, '8b5cf6'),
      (9, 29, '7c3aed'),
      (26, 29, '0c0805'),
      (19, 30, '7c3aed'),
      (10, 31, '7c3aed'),
      (27, 31, '7c3aed'),
    ],
  ),
  (
    config: {
      'skinTone': 'deepBronze',
      'headShape': 'square',
      'hairStyle': 'spiky',
      'hairColor': 'fireRed',
      'eyes': 'happy',
      'eyeColor': 'crimson',
      'eyebrows': 'raised',
      'mouth': 'grin',
      'facialHair': 'beard',
      'headwear': 'trainerCap',
      'headwearColor': 'blue',
      'glasses': 'vrVisor',
      'glassesColor': 'black',
      'accessory': 'blush',
      'shirtColor': 'teal',
      'background': 'ocean',
      'bgColor': '#075985',
      'aura': 'none',
    },
    samples: [
      (5, 3, '0c0805'),
      (20, 3, '0c0805'),
      (13, 4, 'ffffff'),
      (6, 5, '3b82f6'),
      (21, 5, '3b82f6'),
      (14, 6, '3b82f6'),
      (7, 7, '3b82f6'),
      (22, 7, '3b82f6'),
      (15, 8, 'ffffff'),
      (7, 9, '1e40af'),
      (22, 9, '1e40af'),
      (13, 10, '1e40af'),
      (4, 11, '0c0805'),
      (19, 11, '0c0805'),
      (12, 12, '734122'),
      (5, 13, '0c0805'),
      (20, 13, '0c0805'),
      (11, 14, '38bdf8'),
      (26, 14, '0c0805'),
      (17, 15, '38bdf8'),
      (8, 16, '0f172a'),
      (23, 16, '0f172a'),
      (14, 17, '0c0805'),
      (5, 18, '0c0805'),
      (20, 18, 'dc2626'),
      (13, 19, 'ffffff'),
      (8, 20, '734122'),
      (23, 20, '734122'),
      (18, 21, 'dc2626'),
      (13, 22, 'dc2626'),
      (9, 23, 'dc2626'),
      (24, 23, '0c0805'),
      (21, 24, 'dc2626'),
      (20, 25, '0c0805'),
      (11, 27, '14b8a6'),
      (10, 28, '0d9488'),
      (5, 29, '0c0805'),
      (20, 29, '0d9488'),
      (11, 30, '0d9488'),
      (26, 30, '0c0805'),
      (15, 31, '0d9488'),
    ],
  ),
  (
    config: {
      'skinTone': 'light',
      'headShape': 'classic',
      'hairStyle': 'messy',
      'hairColor': 'silver',
      'eyes': 'wink',
      'eyeColor': 'amber',
      'eyebrows': 'soft',
      'mouth': 'neutral',
      'facialHair': 'stubble',
      'headwear': 'beanie',
      'headwearColor': 'white',
      'glasses': 'pixelShades',
      'glassesColor': 'gold',
      'accessory': 'none',
      'shirtColor': 'white',
      'background': 'dark',
      'bgColor': '#18181b',
      'aura': 'sparkles',
    },
    samples: [
      (14, 1, '0c0805'),
      (16, 2, 'f8fafc'),
      (9, 3, 'f8fafc'),
      (24, 3, 'e2e8f0'),
      (17, 4, 'f8fafc'),
      (10, 5, 'e2e8f0'),
      (25, 5, 'e2e8f0'),
      (18, 6, 'e2e8f0'),
      (11, 7, 'e2e8f0'),
      (26, 7, '0c0805'),
      (18, 8, '0c0805'),
      (9, 9, '94a3b8'),
      (24, 9, '94a3b8'),
      (15, 10, '94a3b8'),
      (6, 11, '0c0805'),
      (21, 11, '0c0805'),
      (14, 12, 'fbe4c8'),
      (7, 13, '0c0805'),
      (22, 13, '0c0805'),
      (13, 14, '78350f'),
      (4, 15, '0c0805'),
      (19, 15, '78350f'),
      (10, 16, '78350f'),
      (25, 16, '0c0805'),
      (16, 17, '0c0805'),
      (7, 18, 'a79784'),
      (22, 18, 'fbe4c8'),
      (15, 19, 'fbe4c8'),
      (10, 20, 'fbe4c8'),
      (25, 20, '0c0805'),
      (20, 21, 'a79784'),
      (15, 22, 'fbe4c8'),
      (12, 23, 'e2c09c'),
      (13, 24, '0c0805'),
      (17, 25, 'fbe4c8'),
      (10, 27, '0c0805'),
      (9, 28, '0c0805'),
      (24, 28, '0c0805'),
      (19, 29, 'f1f5f9'),
      (10, 30, 'f1f5f9'),
      (25, 30, 'f1f5f9'),
      (14, 31, 'f1f5f9'),
    ],
  ),
  (
    config: {
      'skinTone': 'warmBrown',
      'headShape': 'classic',
      'hairStyle': 'sidePart',
      'hairColor': 'black',
      'eyes': 'focused',
      'eyeColor': 'emerald',
      'eyebrows': 'neutral',
      'mouth': 'smile',
      'facialHair': 'mustache',
      'headwear': 'bandana',
      'headwearColor': 'red',
      'glasses': 'none',
      'glassesColor': 'silver',
      'accessory': 'none',
      'shirtColor': 'navy',
      'background': 'emerald',
      'bgColor': '#064e3b',
      'aura': 'none',
    },
    samples: [
      (8, 3, '0c0805'),
      (22, 3, '0c0805'),
      (20, 4, '222227'),
      (16, 5, '42424b'),
      (10, 6, '42424b'),
      (24, 6, '222227'),
      (17, 7, '0c0805'),
      (6, 8, 'ef4444'),
      (20, 8, 'ffffff'),
      (9, 9, 'ef4444'),
      (23, 9, 'ef4444'),
      (12, 10, 'ef4444'),
      (26, 10, '0c0805'),
      (15, 11, 'a2653e'),
      (5, 12, '0c0805'),
      (19, 12, '0c0805'),
      (9, 13, '0c0805'),
      (23, 13, 'a2653e'),
      (11, 14, 'a2653e'),
      (25, 14, '0c0805'),
      (15, 15, 'a2653e'),
      (5, 16, '7e4624'),
      (19, 16, '0c0805'),
      (9, 17, 'a2653e'),
      (23, 17, 'a2653e'),
      (13, 18, '222227'),
      (27, 18, '0c0805'),
      (19, 19, '0c0805'),
      (13, 20, 'a2653e'),
      (7, 21, 'a2653e'),
      (21, 21, 'a2653e'),
      (15, 22, '0c0805'),
      (11, 23, '7e4624'),
      (11, 24, '0c0805'),
      (14, 25, 'a2653e'),
      (18, 26, 'a2653e'),
      (20, 27, '3b82f6'),
      (18, 28, '3b82f6'),
      (12, 29, '2563eb'),
      (26, 29, '0c0805'),
      (16, 30, '2563eb'),
      (4, 31, '2563eb'),
      (18, 31, '2563eb'),
    ],
  ),
  (
    config: {
      'skinTone': 'peach',
      'headShape': 'classic',
      'hairStyle': 'buzz',
      'hairColor': 'emerald',
      'eyes': 'trainer',
      'eyeColor': 'darkBrown',
      'eyebrows': 'neutral',
      'mouth': 'smile',
      'facialHair': 'shaved',
      'headwear': 'none',
      'headwearColor': 'black',
      'glasses': 'none',
      'glassesColor': 'black',
      'accessory': 'none',
      'shirtColor': 'crimson',
      'background': 'slate',
      'bgColor': '#334155',
      'aura': 'none',
    },
    samples: [
      (7, 5, '0c0805'),
      (20, 5, '0c0805'),
      (15, 6, '10b981'),
      (9, 7, '10b981'),
      (22, 7, '10b981'),
      (15, 8, '48d5a1'),
      (8, 9, '10b981'),
      (21, 9, '10b981'),
      (14, 10, '0c0805'),
      (7, 11, '10b981'),
      (20, 11, 'ffd8b3'),
      (13, 12, 'ffd8b3'),
      (4, 13, '0c0805'),
      (17, 13, 'ffd8b3'),
      (6, 14, '0c0805'),
      (19, 14, 'ffffff'),
      (8, 15, 'ffd8b3'),
      (21, 15, '0c0805'),
      (10, 16, '542d17'),
      (23, 16, 'ffd8b3'),
      (12, 17, 'ffd8b3'),
      (25, 17, '0c0805'),
      (14, 18, 'aa8f76'),
      (27, 18, '0c0805'),
      (18, 19, 'ffd8b3'),
      (11, 20, 'ffd8b3'),
      (24, 20, 'aa8f76'),
      (17, 21, 'ffd8b3'),
      (10, 22, 'aa8f76'),
      (23, 22, '0c0805'),
      (18, 23, 'a07a5d'),
      (17, 24, '0c0805'),
      (19, 25, 'ffd8b3'),
      (10, 27, '0c0805'),
      (7, 28, '0c0805'),
      (20, 28, 'dc2626'),
      (13, 29, 'dc2626'),
      (26, 29, '0c0805'),
      (15, 30, 'dc2626'),
      (28, 30, '0c0805'),
      (15, 31, 'dc2626'),
      (28, 31, '0c0805'),
    ],
  ),
];

void main() {
  testWidgets('paints every palette and enum option without error', (
    tester,
  ) async {
    const base = PixelAvatarConfig();
    final configs = [
      for (final v in SkinTone.values) base.copyWith(skinTone: v),
      for (final v in HeadShape.values) base.copyWith(headShape: v),
      for (final v in HairStyle.values) base.copyWith(hairStyle: v),
      for (final v in HairColor.values) base.copyWith(hairColor: v),
      for (final v in EyeExpression.values) base.copyWith(eyes: v),
      for (final v in EyeColor.values) base.copyWith(eyeColor: v),
      for (final v in EyebrowStyle.values) base.copyWith(eyebrows: v),
      for (final v in MouthExpression.values) base.copyWith(mouth: v),
      for (final v in FacialHair.values) base.copyWith(facialHair: v),
      for (final v in Headwear.values) base.copyWith(headwear: v),
      for (final v in HeadwearColor.values) base.copyWith(headwearColor: v),
      for (final v in Glasses.values) base.copyWith(glasses: v),
      for (final v in GlassesColor.values) base.copyWith(glassesColor: v),
      for (final v in FaceAccessory.values) base.copyWith(accessory: v),
      for (final v in ShirtColor.values) base.copyWith(shirtColor: v),
      for (final v in BackgroundPattern.values) base.copyWith(background: v),
      for (final v in AuraEffect.values) base.copyWith(aura: v),
    ];
    for (final config in configs) {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, 120, 120));
      expect(
        () =>
            PixelAvatarPainter(config: config)
                .paint(canvas, const Size(120, 120)),
        returnsNormally,
      );
      recorder.endRecording();
    }
  });

  testWidgets('pixel colors match the website SVG for reference configs', (
    tester,
  ) async {
    for (final render in _referenceRenders) {
      final config = PixelAvatarConfig.fromJson(
        Map<String, dynamic>.from(render.config),
      );
      final bytes = await _renderBytes(tester, config);
      for (final (x, y, hex) in render.samples) {
        expect(
          _alphaAt(bytes, x, y),
          255,
          reason: 'cell $x,$y should be opaque',
        );
        expect(_hexAt(bytes, x, y), hex, reason: 'cell $x,$y');
      }
    }
  });

  testWidgets('feminine looks paint every shape cell in its final color', (
    tester,
  ) async {
    var checked = 0;
    for (final hairStyle in feminineHairStyles) {
      for (final headwear in Headwear.values) {
        final config = PixelAvatarConfig(
          hairStyle: hairStyle,
          headwear: headwear,
          hairColor: HairColor.golden,
          headwearColor: HeadwearColor.blue,
          eyes: EyeExpression.lashes,
          mouth: MouthExpression.lipstick,
          background: BackgroundPattern.ocean,
        );
        final bytes = await _renderBytes(tester, config);
        final expected = _expectedOpaqueCells(config);
        for (var i = 0; i < expected.length; i++) {
          final hex = expected[i];
          if (hex == null || hex == '?') continue;
          final (x, y) = (i % 32, i ~/ 32);
          expect(
            _hexAt(bytes, x, y),
            hex,
            reason: '$hairStyle + $headwear cell $x,$y',
          );
          checked++;
        }
      }
    }
    expect(checked, greaterThan(feminineHairStyles.length * 7 * 900));
  });

  testWidgets('feminine details land on the website coordinates', (
    tester,
  ) async {
    final ponytail = await _renderBytes(
      tester,
      const PixelAvatarConfig(
        hairStyle: HairStyle.ponytail,
        mouth: MouthExpression.lipstick,
        eyes: EyeExpression.lashes,
      ),
    );
    expect(_hexAt(ponytail, 28, 8), 'c25b6e');
    expect(_hexAt(ponytail, 14, 21), 'c25b6e');
    expect(_hexAt(ponytail, 14, 22), '8e3446');
    expect(_hexAt(ponytail, 23, 13), '0c0805');

    final long = await _renderBytes(
      tester,
      const PixelAvatarConfig(hairStyle: HairStyle.long),
    );
    expect(_hexAt(long, 8, 25), _hex(hairPalettes['brown']!.shadow));

    final bun = await _renderBytes(
      tester,
      const PixelAvatarConfig(hairStyle: HairStyle.bun),
    );
    expect(_hexAt(bun, 13, 1), _hex(hairPalettes['brown']!.highlight));
    expect(_hexAt(bun, 12, 0), '0c0805');
    final bunUnderBeanie = await _renderBytes(
      tester,
      const PixelAvatarConfig(
        hairStyle: HairStyle.bun,
        headwear: Headwear.beanie,
      ),
    );
    expect(_alphaAt(bunUnderBeanie, 12, 0), 0);

    final flower = await _renderBytes(
      tester,
      const PixelAvatarConfig(
        headwear: Headwear.flowerClip,
        headwearColor: HeadwearColor.gold,
      ),
    );
    expect(_hexAt(flower, 6, 7), 'facc15');
    expect(_hexAt(flower, 4, 6), _hex(headwearPalettes['gold']!.base));
  });

  testWidgets('overlapping sparkles blend once like the website group', (
    tester,
  ) async {
    final bytes = await _renderBytes(
      tester,
      const PixelAvatarConfig(
        background: BackgroundPattern.dark,
        aura: AuraEffect.sparkles,
      ),
    );
    expect(_hexAt(bytes, 3, 7), _hexAt(bytes, 3, 6));
  });

  testWidgets(
    'background none leaves the corner transparent and emerald fills it',
    (tester) async {
      final none = await _renderBytes(tester, const PixelAvatarConfig());
      expect(_alphaAt(none, 0, 0), 0);
      final emerald = await _renderBytes(
        tester,
        const PixelAvatarConfig(background: BackgroundPattern.emerald),
      );
      expect(_hexAt(emerald, 0, 0), '064e3b');
      expect(_hexAt(emerald, 31, 31), '064e3b');
    },
  );

  testWidgets(
    'custom bgColor overrides the palette base and transparent hides it',
    (tester) async {
      final custom = await _renderBytes(
        tester,
        const PixelAvatarConfig(
          background: BackgroundPattern.dark,
          bgColor: '#abcdef',
        ),
      );
      expect(_hexAt(custom, 0, 0), 'abcdef');
      final hidden = await _renderBytes(
        tester,
        const PixelAvatarConfig(
          background: BackgroundPattern.dark,
          bgColor: 'transparent',
        ),
      );
      expect(_alphaAt(hidden, 0, 0), 0);
    },
  );

  test('palette tables cover every enum option', () {
    expect(
      skinPalettes.keys.toSet(),
      SkinTone.values.map((v) => v.name).toSet(),
    );
    expect(
      hairPalettes.keys.toSet(),
      HairColor.values.map((v) => v.name).toSet(),
    );
    expect(
      eyePalettes.keys.toSet(),
      EyeColor.values.map((v) => v.name).toSet(),
    );
    expect(
      headwearPalettes.keys.toSet(),
      HeadwearColor.values.map((v) => v.name).toSet(),
    );
    expect(
      glassesPalettes.keys.toSet(),
      GlassesColor.values.map((v) => v.name).toSet(),
    );
    expect(
      backgroundPalettes.keys.toSet(),
      BackgroundPattern.values.map((v) => v.name).toSet(),
    );
    expect(
      shirtPalettes.keys.toSet(),
      ShirtColor.values.map((v) => v.name).toSet(),
    );
  });
}
