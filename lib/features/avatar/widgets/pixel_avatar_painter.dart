import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_color.dart';

const _gridSize = 32.0;

final class PixelAvatarPainter extends CustomPainter {
  const PixelAvatarPainter({required this.config});

  final PixelAvatarConfig config;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / _gridSize, size.height / _gridSize);
    _AvatarLayers(_PixelGrid(canvas), config)
      ..background()
      ..neckAndShirt()
      ..headAndSkin()
      ..eyesAndBrows()
      ..mouth()
      ..hairFront()
      ..facialHair()
      ..headwear()
      ..accessory()
      ..glasses()
      ..aura();
    canvas.restore();
  }

  @override
  bool shouldRepaint(PixelAvatarPainter oldDelegate) =>
      oldDelegate.config != config;
}

final class _PixelGrid {
  _PixelGrid(this._canvas);

  final Canvas _canvas;
  final Paint _paint = Paint()..isAntiAlias = false;

  void rect(
    int x,
    int y,
    int width,
    int height,
    Color color, {
    double opacity = 1,
  }) {
    _paint.color = opacity == 1 ? color : color.withValues(alpha: opacity);
    _canvas.drawRect(
      Rect.fromLTWH(
        x.toDouble(),
        y.toDouble(),
        width.toDouble(),
        height.toDouble(),
      ),
      _paint,
    );
  }

  void polygon(List<int> coordinates, Color color) {
    final path = Path()
      ..moveTo(coordinates[0].toDouble(), coordinates[1].toDouble());
    for (var i = 2; i < coordinates.length; i += 2) {
      path.lineTo(coordinates[i].toDouble(), coordinates[i + 1].toDouble());
    }
    path.close();
    _paint.color = color;
    _canvas.drawPath(path, _paint);
  }

  void cells(List<int> xy, Color color, {double opacity = 1}) {
    for (var i = 0; i < xy.length; i += 2) {
      rect(xy[i], xy[i + 1], 1, 1, color, opacity: opacity);
    }
  }
}

final class _AvatarLayers {
  _AvatarLayers(this._grid, this._config)
    : _skin = skinPalettes[_config.skinTone.name]!,
      _hair = hairPalettes[_config.hairColor.name]!,
      _eye = eyePalettes[_config.eyeColor.name]!,
      _headwear = headwearPalettes[_config.headwearColor.name]!,
      _glasses = glassesPalettes[_config.glassesColor.name]!,
      _shirt = shirtPalettes[_config.shirtColor.name]!;

  final _PixelGrid _grid;
  final PixelAvatarConfig _config;
  final AvatarTonePalette _skin;
  final AvatarTonePalette _hair;
  final AvatarEyePalette _eye;
  final AvatarHeadwearPalette _headwear;
  final AvatarGlassesPalette _glasses;
  final AvatarShirtPalette _shirt;

  bool get _hasHat =>
      _config.headwear == Headwear.trainerCap ||
      _config.headwear == Headwear.beanie;

  bool get _hasHeadwearExceptBandana =>
      _config.headwear != Headwear.none && _config.headwear != Headwear.bandana;

  void background() {
    final color = _backgroundColor();
    if (color == null) return;
    _grid.rect(0, 0, 32, 32, color);
  }

  Color? _backgroundColor() {
    if (_config.background == BackgroundPattern.none) return null;
    final raw = _config.bgColor;
    if (raw == 'transparent') return null;
    final custom = raw == null || raw.isEmpty ? null : parseAvatarHex(raw);
    return custom ?? backgroundPalettes[_config.background.name]?.base;
  }

  void neckAndShirt() {
    _grid
      ..rect(11, 22, 10, 5, avatarOutline)
      ..rect(12, 22, 8, 5, _skin.base)
      ..rect(12, 22, 8, 3, _skin.shadow)
      ..polygon(const [
        9,
        27,
        23,
        27,
        23,
        28,
        25,
        28,
        25,
        29,
        27,
        29,
        27,
        30,
        29,
        30,
        29,
        32,
        3,
        32,
        3,
        30,
        5,
        30,
        5,
        29,
        7,
        29,
        7,
        28,
        9,
        28,
      ], avatarOutline)
      ..polygon(const [
        10,
        28,
        22,
        28,
        22,
        29,
        24,
        29,
        24,
        30,
        26,
        30,
        26,
        31,
        28,
        31,
        28,
        32,
        4,
        32,
        4,
        31,
        6,
        31,
        6,
        30,
        8,
        30,
        8,
        29,
        10,
        29,
      ], _shirt.base)
      ..rect(12, 27, 8, 1, avatarOutline)
      ..rect(11, 27, 1, 1, _shirt.collar)
      ..rect(20, 27, 1, 1, _shirt.collar)
      ..rect(12, 28, 8, 1, _shirt.collar);
  }

  void headAndSkin() {
    _grid
      ..rect(4, 13, 3, 6, avatarOutline)
      ..rect(5, 14, 2, 4, _skin.base)
      ..rect(5, 15, 1, 2, _skin.shadow)
      ..rect(25, 13, 3, 6, avatarOutline)
      ..rect(25, 14, 2, 4, _skin.base)
      ..rect(26, 15, 1, 2, _skin.shadow)
      ..rect(6, 8, 20, 15, avatarOutline)
      ..rect(7, 8, 18, 14, _skin.base);
    switch (_config.headShape) {
      case HeadShape.square:
        _grid
          ..rect(7, 22, 18, 2, avatarOutline)
          ..rect(8, 22, 16, 2, _skin.base)
          ..rect(9, 24, 14, 2, avatarOutline)
          ..rect(10, 24, 12, 1, _skin.shadow);
      case HeadShape.round:
        _grid
          ..rect(8, 22, 16, 1, avatarOutline)
          ..rect(9, 22, 14, 1, _skin.base)
          ..rect(9, 23, 14, 1, avatarOutline)
          ..rect(10, 23, 12, 1, _skin.base)
          ..rect(11, 24, 10, 1, avatarOutline)
          ..rect(12, 24, 8, 1, _skin.shadow);
      case HeadShape.classic:
        _grid
          ..rect(8, 22, 16, 2, avatarOutline)
          ..rect(9, 22, 14, 1, _skin.base)
          ..rect(10, 23, 12, 2, avatarOutline)
          ..rect(11, 23, 10, 1, _skin.shadow)
          ..rect(12, 24, 8, 1, avatarOutline);
    }
  }

  void accessory() {
    switch (_config.accessory) {
      case FaceAccessory.blush:
        _grid
          ..rect(9, 17, 3, 1, avatarBlush, opacity: 0.65)
          ..rect(19, 17, 3, 1, avatarBlush, opacity: 0.65);
      case FaceAccessory.earring:
        final y = _config.headwear == Headwear.headphones ? 21 : 17;
        _grid
          ..rect(4, y, 2, 2, avatarEarringGold)
          ..rect(4, y, 1, 1, avatarEarringShine)
          ..rect(26, y, 2, 2, avatarEarringGold)
          ..rect(27, y, 1, 1, avatarEarringShine);
      case FaceAccessory.none:
    }
  }

  void eyesAndBrows() {
    _brows();
    _leftEye();
    _rightEye();
  }

  void _brows() {
    switch (_config.eyebrows) {
      case EyebrowStyle.intense:
        _grid
          ..rect(8, 11, 2, 1, avatarOutline)
          ..rect(10, 12, 3, 1, avatarOutline)
          ..rect(18, 12, 3, 1, avatarOutline)
          ..rect(21, 11, 2, 1, avatarOutline);
      case EyebrowStyle.raised:
        _grid
          ..rect(8, 12, 4, 1, avatarOutline)
          ..rect(19, 10, 4, 1, avatarOutline);
      case EyebrowStyle.soft:
        _grid
          ..rect(8, 12, 3, 1, avatarOutline)
          ..rect(10, 11, 2, 1, avatarOutline)
          ..rect(19, 11, 2, 1, avatarOutline)
          ..rect(20, 12, 3, 1, avatarOutline);
      case EyebrowStyle.neutral:
        _grid
          ..rect(8, 12, 4, 1, avatarOutline)
          ..rect(19, 12, 4, 1, avatarOutline);
    }
  }

  void _leftEye() {
    switch (_config.eyes) {
      case EyeExpression.happy:
        _grid
          ..rect(9, 15, 1, 1, avatarOutline)
          ..rect(10, 14, 2, 1, avatarOutline)
          ..rect(12, 15, 1, 1, avatarOutline);
      case EyeExpression.cool:
        _grid
          ..rect(9, 14, 4, 2, avatarOutline)
          ..rect(10, 15, 2, 1, _eye.iris)
          ..rect(10, 15, 1, 1, avatarWhite);
      case EyeExpression.focused:
        _grid
          ..rect(9, 15, 3, 2, avatarOutline)
          ..rect(9, 15, 1, 1, avatarWhite);
      case EyeExpression.wink:
      case EyeExpression.trainer:
        _grid
          ..rect(9, 14, 3, 3, avatarOutline)
          ..rect(9, 15, 2, 2, _eye.iris)
          ..rect(10, 15, 1, 1, _eye.pupil)
          ..rect(9, 14, 1, 1, avatarWhite);
    }
  }

  void _rightEye() {
    switch (_config.eyes) {
      case EyeExpression.happy:
        _grid
          ..rect(18, 15, 1, 1, avatarOutline)
          ..rect(19, 14, 2, 1, avatarOutline)
          ..rect(21, 15, 1, 1, avatarOutline);
      case EyeExpression.cool:
        _grid
          ..rect(18, 14, 4, 2, avatarOutline)
          ..rect(19, 15, 2, 1, _eye.iris)
          ..rect(19, 15, 1, 1, avatarWhite);
      case EyeExpression.focused:
        _grid
          ..rect(19, 15, 3, 2, avatarOutline)
          ..rect(19, 15, 1, 1, avatarWhite);
      case EyeExpression.wink:
        _grid
          ..rect(18, 14, 1, 1, avatarOutline)
          ..rect(19, 15, 4, 1, avatarOutline);
      case EyeExpression.trainer:
        _grid
          ..rect(19, 14, 3, 3, avatarOutline)
          ..rect(19, 15, 2, 2, _eye.iris)
          ..rect(20, 15, 1, 1, _eye.pupil)
          ..rect(19, 14, 1, 1, avatarWhite);
    }
  }

  void mouth() {
    if (_config.facialHair == FacialHair.beard) return;
    switch (_config.mouth) {
      case MouthExpression.smirk:
        _grid
          ..rect(14, 22, 4, 1, avatarOutline)
          ..rect(18, 21, 2, 1, avatarOutline);
      case MouthExpression.grin:
        _grid
          ..rect(13, 20, 6, 3, avatarOutline)
          ..rect(14, 20, 4, 2, avatarWhite)
          ..rect(14, 22, 4, 1, avatarRed);
      case MouthExpression.neutral:
        _grid.rect(14, 21, 4, 1, avatarOutline);
      case MouthExpression.smile:
        _grid
          ..rect(13, 21, 1, 1, avatarOutline)
          ..rect(14, 22, 4, 1, avatarOutline)
          ..rect(18, 21, 1, 1, avatarOutline);
    }
  }

  void hairFront() {
    switch (_config.hairStyle) {
      case HairStyle.spiky:
        if (!_hasHeadwearExceptBandana) {
          _grid
            ..rect(8, 2, 3, 3, avatarOutline)
            ..rect(9, 3, 1, 2, _hair.base)
            ..rect(13, 1, 4, 4, avatarOutline)
            ..rect(14, 2, 2, 3, _hair.base)
            ..rect(14, 2, 1, 2, _hair.highlight)
            ..rect(19, 2, 4, 3, avatarOutline)
            ..rect(20, 3, 2, 2, _hair.base)
            ..rect(24, 4, 3, 3, avatarOutline)
            ..rect(24, 5, 2, 2, _hair.base);
        }
        _grid
          ..rect(5, 5, 22, 6, avatarOutline)
          ..rect(6, 5, 20, 6, _hair.base)
          ..rect(8, 6, 15, 2, _hair.highlight)
          ..rect(6, 9, 3, 4, avatarOutline)
          ..rect(7, 9, 2, 3, _hair.base)
          ..rect(7, 12, 1, 1, avatarOutline)
          ..rect(13, 8, 5, 3, avatarOutline)
          ..rect(14, 8, 3, 2, _hair.base)
          ..rect(23, 9, 3, 4, avatarOutline)
          ..rect(23, 9, 2, 3, _hair.base)
          ..rect(24, 12, 1, 1, avatarOutline);
      case HairStyle.messy:
        if (!_hasHat) {
          _grid
            ..rect(7, 3, 3, 3, avatarOutline)
            ..rect(8, 4, 1, 2, _hair.base)
            ..rect(11, 2, 4, 4, avatarOutline)
            ..rect(12, 3, 2, 3, _hair.base)
            ..rect(17, 2, 4, 4, avatarOutline)
            ..rect(18, 3, 2, 3, _hair.base)
            ..rect(22, 3, 4, 3, avatarOutline)
            ..rect(23, 4, 2, 2, _hair.base);
        }
        _grid
          ..rect(5, 5, 22, 7, avatarOutline)
          ..rect(6, 6, 20, 6, _hair.base)
          ..rect(6, 9, 4, 4, avatarOutline)
          ..rect(7, 9, 2, 3, _hair.base)
          ..rect(12, 8, 7, 3, avatarOutline)
          ..rect(13, 8, 5, 2, _hair.base)
          ..rect(22, 9, 4, 4, avatarOutline)
          ..rect(23, 9, 2, 3, _hair.base);
      case HairStyle.sidePart:
        if (!_hasHat) {
          _grid.rect(8, 3, 16, 4, avatarOutline);
        }
        _grid
          ..rect(6, 5, 20, 6, avatarOutline)
          ..rect(9, 4, 14, 4, _hair.base)
          ..rect(7, 5, 18, 6, _hair.base)
          ..rect(9, 5, 12, 2, _hair.highlight)
          ..rect(6, 9, 4, 5, avatarOutline)
          ..rect(7, 9, 2, 4, _hair.base)
          ..rect(10, 8, 10, 3, avatarOutline)
          ..rect(10, 8, 9, 2, _hair.base)
          ..rect(23, 9, 3, 3, avatarOutline)
          ..rect(23, 9, 2, 2, _hair.base);
      case HairStyle.curly:
        if (!_hasHat) {
          _grid
            ..rect(7, 2, 5, 4, avatarOutline)
            ..rect(8, 3, 3, 3, _hair.base)
            ..rect(13, 2, 5, 4, avatarOutline)
            ..rect(14, 3, 3, 3, _hair.base)
            ..rect(19, 2, 5, 4, avatarOutline)
            ..rect(20, 3, 3, 3, _hair.base);
        }
        _grid
          ..rect(5, 5, 22, 7, avatarOutline)
          ..rect(6, 6, 20, 6, _hair.base)
          ..rect(4, 8, 4, 5, avatarOutline)
          ..rect(5, 9, 2, 4, _hair.base)
          ..rect(24, 8, 4, 5, avatarOutline)
          ..rect(25, 9, 2, 4, _hair.base)
          ..rect(9, 9, 14, 2, avatarOutline)
          ..rect(10, 9, 12, 1, _hair.base);
      case HairStyle.buzz:
        _grid
          ..rect(7, 5, 18, 5, avatarOutline)
          ..rect(6, 7, 20, 4, avatarOutline)
          ..rect(8, 6, 16, 4, _hair.base)
          ..rect(7, 7, 18, 3, _hair.base)
          ..rect(8, 8, 16, 1, _hair.highlight, opacity: 0.6)
          ..rect(6, 9, 2, 4, avatarOutline)
          ..rect(7, 9, 1, 3, _hair.base)
          ..rect(24, 9, 2, 4, avatarOutline)
          ..rect(24, 9, 1, 3, _hair.base);
      case HairStyle.trainer:
        if (!_hasHat) {
          _grid
            ..rect(9, 3, 2, 2, avatarOutline)
            ..rect(15, 3, 3, 2, avatarOutline)
            ..rect(23, 4, 2, 2, avatarOutline);
        }
        _grid
          ..rect(6, 5, 20, 7, avatarOutline)
          ..rect(5, 7, 22, 6, avatarOutline)
          ..rect(7, 5, 18, 6, _hair.base)
          ..rect(6, 7, 20, 5, _hair.base)
          ..rect(8, 6, 15, 2, _hair.highlight)
          ..rect(5, 8, 3, 9, avatarOutline)
          ..rect(6, 8, 2, 8, _hair.base)
          ..rect(24, 8, 3, 9, avatarOutline)
          ..rect(24, 8, 2, 8, _hair.base)
          ..rect(6, 9, 3, 4, avatarOutline)
          ..rect(7, 9, 2, 3, _hair.base)
          ..rect(10, 8, 4, 3, avatarOutline)
          ..rect(11, 8, 3, 2, _hair.base)
          ..rect(16, 8, 4, 3, avatarOutline)
          ..rect(17, 8, 3, 2, _hair.base)
          ..rect(23, 9, 3, 4, avatarOutline)
          ..rect(23, 9, 2, 3, _hair.base);
    }
  }

  void facialHair() {
    switch (_config.facialHair) {
      case FacialHair.shaved:
      case FacialHair.stubble:
        _grid.cells(
          const [
            12,
            18,
            14,
            18,
            17,
            18,
            19,
            18,
            7,
            18,
            8,
            19,
            7,
            20,
            9,
            21,
            24,
            18,
            23,
            19,
            24,
            20,
            22,
            21,
            11,
            21,
            13,
            21,
            15,
            21,
            18,
            21,
            20,
            21,
            10,
            22,
            12,
            22,
            14,
            22,
            17,
            22,
            19,
            22,
            21,
            22,
            11,
            23,
            13,
            23,
            15,
            23,
            18,
            23,
            12,
            24,
            14,
            24,
            17,
            24,
          ],
          avatarOutline,
          opacity: 0.35,
        );
      case FacialHair.mustache:
        _grid
          ..rect(11, 18, 10, 2, avatarOutline)
          ..rect(12, 18, 8, 1, _hair.base)
          ..rect(10, 19, 1, 1, avatarOutline)
          ..rect(21, 19, 1, 1, avatarOutline);
      case FacialHair.lightBeard:
        _grid
          ..rect(6, 16, 2, 6, avatarOutline)
          ..rect(7, 17, 1, 4, _hair.base)
          ..rect(24, 16, 2, 6, avatarOutline)
          ..rect(24, 17, 1, 4, _hair.base)
          ..rect(8, 21, 3, 2, avatarOutline)
          ..rect(8, 21, 2, 1, _hair.base)
          ..rect(21, 21, 3, 2, avatarOutline)
          ..rect(22, 21, 2, 1, _hair.base)
          ..rect(10, 23, 12, 2, avatarOutline)
          ..rect(11, 23, 10, 1, _hair.base)
          ..rect(12, 24, 8, 1, avatarOutline)
          ..rect(11, 18, 10, 2, avatarOutline)
          ..rect(12, 18, 8, 2, _hair.base)
          ..rect(10, 19, 1, 1, avatarOutline)
          ..rect(21, 19, 1, 1, avatarOutline)
          ..rect(13, 18, 2, 1, _hair.highlight)
          ..rect(17, 18, 2, 1, _hair.highlight);
      case FacialHair.beard:
        _grid
          ..rect(6, 16, 2, 6, avatarOutline)
          ..rect(7, 17, 1, 5, _hair.base)
          ..rect(24, 16, 2, 6, avatarOutline)
          ..rect(24, 17, 1, 5, _hair.base)
          ..rect(7, 21, 18, 4, avatarOutline)
          ..rect(8, 21, 16, 3, _hair.base)
          ..rect(9, 24, 14, 2, avatarOutline)
          ..rect(10, 24, 12, 1, _hair.base)
          ..rect(11, 25, 10, 1, avatarOutline)
          ..rect(10, 18, 12, 2, avatarOutline)
          ..rect(11, 18, 10, 1, _hair.base)
          ..rect(10, 19, 1, 1, avatarOutline)
          ..rect(21, 19, 1, 1, avatarOutline)
          ..rect(12, 19, 8, 2, _skin.base);
        _beardMouth();
      case FacialHair.none:
    }
  }

  void _beardMouth() {
    switch (_config.mouth) {
      case MouthExpression.grin:
        _grid
          ..rect(12, 19, 8, 2, avatarOutline)
          ..rect(13, 19, 6, 1, avatarWhite);
      case MouthExpression.smirk:
      case MouthExpression.smile:
        _grid
          ..rect(13, 19, 6, 2, avatarOutline)
          ..rect(14, 19, 4, 1, avatarRed);
      case MouthExpression.neutral:
        _grid.rect(13, 19, 6, 1, avatarOutline);
    }
  }

  void headwear() {
    final color = _headwear;
    switch (_config.headwear) {
      case Headwear.trainerCap:
        _grid
          ..rect(5, 3, 22, 7, avatarOutline)
          ..rect(6, 4, 20, 6, color.base)
          ..rect(11, 4, 10, 5, color.accent)
          ..rect(14, 5, 4, 3, color.base)
          ..rect(4, 9, 24, 3, avatarOutline)
          ..rect(5, 9, 22, 2, color.shadow);
      case Headwear.beanie:
        _grid
          ..rect(5, 2, 22, 8, avatarOutline)
          ..rect(6, 3, 20, 7, color.base)
          ..rect(9, 3, 14, 2, color.accent)
          ..rect(4, 8, 24, 4, avatarOutline)
          ..rect(5, 9, 22, 2, color.shadow)
          ..rect(14, 1, 4, 3, avatarOutline)
          ..rect(15, 1, 2, 2, color.accent);
      case Headwear.headphones:
        _grid
          ..rect(6, 2, 20, 4, avatarOutline)
          ..rect(7, 3, 18, 2, color.accent)
          ..rect(2, 11, 5, 11, avatarOutline)
          ..rect(3, 12, 3, 9, color.base)
          ..rect(3, 15, 3, 3, color.accent)
          ..rect(25, 11, 5, 11, avatarOutline)
          ..rect(26, 12, 3, 9, color.base)
          ..rect(26, 15, 3, 3, color.accent);
      case Headwear.bandana:
        _grid
          ..rect(5, 7, 22, 4, avatarOutline)
          ..rect(6, 8, 20, 3, color.base)
          ..rect(10, 8, 12, 1, color.accent)
          ..rect(2, 8, 4, 7, avatarOutline)
          ..rect(3, 9, 2, 5, color.shadow);
      case Headwear.none:
    }
  }

  void glasses() {
    switch (_config.glasses) {
      case Glasses.pixelShades:
        _grid
          ..rect(6, 13, 20, 5, avatarOutline)
          ..rect(7, 14, 18, 3, _glasses.lens)
          ..rect(8, 14, 2, 1, _glasses.glint)
          ..rect(10, 15, 2, 1, _glasses.glint)
          ..rect(18, 14, 2, 1, _glasses.glint)
          ..rect(20, 15, 2, 1, _glasses.glint);
      case Glasses.retroRound:
        _grid
          ..rect(8, 12, 6, 1, avatarOutline)
          ..rect(7, 13, 8, 5, avatarOutline)
          ..rect(8, 18, 6, 1, avatarOutline)
          ..rect(9, 13, 4, 1, avatarWhite, opacity: 0.35)
          ..rect(8, 14, 6, 3, avatarWhite, opacity: 0.35)
          ..rect(9, 17, 4, 1, avatarWhite, opacity: 0.35)
          ..rect(9, 14, 1, 2, avatarWhite)
          ..rect(18, 12, 6, 1, avatarOutline)
          ..rect(17, 13, 8, 5, avatarOutline)
          ..rect(18, 18, 6, 1, avatarOutline)
          ..rect(19, 13, 4, 1, avatarWhite, opacity: 0.35)
          ..rect(18, 14, 6, 3, avatarWhite, opacity: 0.35)
          ..rect(19, 17, 4, 1, avatarWhite, opacity: 0.35)
          ..rect(19, 14, 1, 2, avatarWhite)
          ..rect(14, 14, 4, 2, avatarOutline);
      case Glasses.vrVisor:
        _grid
          ..rect(5, 13, 22, 5, avatarOutline)
          ..rect(6, 14, 20, 3, avatarVisorDark)
          ..rect(7, 14, 18, 2, avatarVisorBlue)
          ..rect(8, 14, 3, 1, avatarVisorGlare);
      case Glasses.none:
    }
  }

  void aura() {
    if (_config.aura != AuraEffect.sparkles) return;
    _grid
      ..rect(3, 6, 1, 2, avatarWhite, opacity: 0.9)
      ..rect(2, 7, 3, 1, avatarWhite, opacity: 0.9)
      ..rect(28, 5, 1, 2, avatarWhite, opacity: 0.9)
      ..rect(27, 6, 3, 1, avatarWhite, opacity: 0.9)
      ..rect(4, 24, 1, 2, avatarWhite, opacity: 0.9)
      ..rect(3, 25, 3, 1, avatarWhite, opacity: 0.9)
      ..rect(27, 23, 1, 2, avatarWhite, opacity: 0.9)
      ..rect(26, 24, 3, 1, avatarWhite, opacity: 0.9);
  }
}
