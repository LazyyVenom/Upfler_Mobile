import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_color.dart';

sealed class AvatarShape {
  const AvatarShape(this.fill);

  final String fill;
}

final class AvatarRect extends AvatarShape {
  const AvatarRect(this.x, this.y, this.w, this.h, super.fill, {this.opacity});

  final int x;
  final int y;
  final int w;
  final int h;
  final double? opacity;
}

final class AvatarPolygon extends AvatarShape {
  const AvatarPolygon(this.points, super.fill);

  final String points;
}

final class AvatarGroup extends AvatarShape {
  const AvatarGroup(super.fill, this.opacity, this.rects);

  final double opacity;
  final List<(int, int, int, int)> rects;
}

const feminineHairStyles = <HairStyle>[
  HairStyle.long,
  HairStyle.ponytail,
  HairStyle.bun,
  HairStyle.bob,
  HairStyle.braids,
  HairStyle.wavy,
];

const _outline = '#0c0805';
const _white = '#ffffff';
const _red = '#dc2626';
const _lip = '#c25b6e';
const _lipShadow = '#8e3446';
const _tie = '#c25b6e';

List<AvatarShape> buildAvatarShapes(PixelAvatarConfig config) =>
    _ShapeBuilder(config).build();

String avatarShapesToMarkup(List<AvatarShape> shapes) {
  final out = StringBuffer();
  for (final shape in shapes) {
    switch (shape) {
      case AvatarGroup(:final fill, :final opacity, :final rects):
        out.write('<g fill="$fill" opacity="$opacity">');
        for (final (x, y, w, h) in rects) {
          out.write('<rect x="$x" y="$y" width="$w" height="$h"/>');
        }
        out.write('</g>');
      case AvatarPolygon(:final points, :final fill):
        out.write('<polygon points="$points" fill="$fill"/>');
      case AvatarRect(:final x, :final y, :final w, :final h, :final fill):
        final opacity = shape.opacity;
        out.write(
          '<rect x="$x" y="$y" width="$w" height="$h" fill="$fill"'
          '${opacity == null ? '' : ' opacity="$opacity"'}/>',
        );
    }
  }
  return out.toString();
}

final class _ShapeBuilder {
  _ShapeBuilder(this._config)
    : _skin = skinPalettes[_config.skinTone.name]!,
      _hair = hairPalettes[_config.hairColor.name]!,
      _eye = eyePalettes[_config.eyeColor.name]!,
      _hw = headwearPalettes[_config.headwearColor.name]!,
      _glasses = glassesPalettes[_config.glassesColor.name]!,
      _shirt = shirtPalettes[_config.shirtColor.name]!;

  final PixelAvatarConfig _config;
  final AvatarTonePalette _skin;
  final AvatarTonePalette _hair;
  final AvatarEyePalette _eye;
  final AvatarHeadwearPalette _hw;
  final AvatarGlassesPalette _glasses;
  final AvatarShirtPalette _shirt;
  final List<AvatarShape> _shapes = [];

  String get _skinBase => avatarHex(_skin.base);
  String get _skinShadow => avatarHex(_skin.shadow);
  String get _hairBase => avatarHex(_hair.base);
  String get _hairShadow => avatarHex(_hair.shadow);
  String get _hairHighlight => avatarHex(_hair.highlight);

  bool get _hasHat =>
      _config.headwear == Headwear.trainerCap ||
      _config.headwear == Headwear.beanie;

  bool get _hasTopHeadwear =>
      _hasHat || _config.headwear == Headwear.headphones;

  List<AvatarShape> build() {
    _background();
    _hairBack();
    _neckAndShirt();
    _headAndSkin();
    _brows();
    _leftEye();
    _rightEye();
    _mouth();
    _hairFront();
    _facialHair();
    _headwear();
    _accessory();
    _glassesLayer();
    _aura();
    return _shapes;
  }

  void _r(int x, int y, int w, int h, String fill, [double? opacity]) {
    _shapes.add(AvatarRect(x, y, w, h, fill, opacity: opacity));
  }

  void _background() {
    if (_config.background == BackgroundPattern.none ||
        _config.bgColor == 'transparent') {
      return;
    }
    final raw = _config.bgColor;
    final color = raw != null && raw.isNotEmpty
        ? raw
        : avatarHex(backgroundPalettes[_config.background.name]!.base);
    if (color == 'transparent') return;
    _r(0, 0, 32, 32, color);
  }

  void _neckAndShirt() {
    const o = _outline;
    _r(11, 22, 10, 5, o);
    _r(12, 22, 8, 5, _skinBase);
    _r(12, 22, 8, 3, _skinShadow);
    _shapes
      ..add(
        const AvatarPolygon(
          '9,27 23,27 23,28 25,28 25,29 27,29 27,30 29,30 29,32 3,32 3,30 5,30 5,29 7,29 7,28 9,28',
          _outline,
        ),
      )
      ..add(
        AvatarPolygon(
          '10,28 22,28 22,29 24,29 24,30 26,30 26,31 28,31 28,32 4,32 4,31 6,31 6,30 8,30 8,29 10,29',
          avatarHex(_shirt.base),
        ),
      );
    final collar = avatarHex(_shirt.collar);
    _r(12, 27, 8, 1, o);
    _r(11, 27, 1, 1, collar);
    _r(20, 27, 1, 1, collar);
    _r(12, 28, 8, 1, collar);
  }

  void _hairBack() {
    const o = _outline;
    switch (_config.hairStyle) {
      case HairStyle.long:
      case HairStyle.wavy:
        _r(4, 6, 24, 21, o);
        _r(5, 7, 22, 19, _hairShadow);
      case HairStyle.braids:
        _r(5, 6, 22, 18, o);
        _r(6, 7, 20, 16, _hairShadow);
      case HairStyle.bob:
        _r(4, 6, 24, 18, o);
        _r(5, 7, 22, 16, _hairShadow);
      case HairStyle.ponytail:
        _r(26, 4, 4, 1, o);
        _r(25, 5, 6, 4, o);
        _r(27, 9, 5, 12, o);
        _r(28, 21, 3, 2, o);
        _r(29, 23, 1, 1, o);
        _r(26, 5, 4, 3, _hairBase);
        _r(28, 8, 3, 13, _hairBase);
        _r(29, 21, 1, 2, _hairBase);
        _r(30, 10, 1, 10, _hairShadow);
        _r(28, 10, 1, 6, _hairHighlight);
        _r(27, 5, 2, 1, _hairHighlight);
        _r(27, 8, 4, 1, o);
        _r(28, 8, 2, 1, _tie);
      case HairStyle.trainer:
      case HairStyle.spiky:
      case HairStyle.messy:
      case HairStyle.sidePart:
      case HairStyle.curly:
      case HairStyle.buzz:
      case HairStyle.bun:
        return;
    }
  }

  void _headAndSkin() {
    const o = _outline;
    _r(4, 13, 3, 6, o);
    _r(5, 14, 2, 4, _skinBase);
    _r(5, 15, 1, 2, _skinShadow);
    _r(25, 13, 3, 6, o);
    _r(25, 14, 2, 4, _skinBase);
    _r(26, 15, 1, 2, _skinShadow);
    _r(6, 8, 20, 15, o);
    _r(7, 8, 18, 14, _skinBase);
    switch (_config.headShape) {
      case HeadShape.square:
        _r(7, 22, 18, 2, o);
        _r(8, 22, 16, 2, _skinBase);
        _r(9, 24, 14, 2, o);
        _r(10, 24, 12, 1, _skinShadow);
      case HeadShape.round:
        _r(8, 22, 16, 1, o);
        _r(9, 22, 14, 1, _skinBase);
        _r(9, 23, 14, 1, o);
        _r(10, 23, 12, 1, _skinBase);
        _r(11, 24, 10, 1, o);
        _r(12, 24, 8, 1, _skinShadow);
      case HeadShape.classic:
        _r(8, 22, 16, 2, o);
        _r(9, 22, 14, 1, _skinBase);
        _r(10, 23, 12, 2, o);
        _r(11, 23, 10, 1, _skinShadow);
        _r(12, 24, 8, 1, o);
    }
  }

  void _accessory() {
    switch (_config.accessory) {
      case FaceAccessory.blush:
        _r(9, 17, 3, 1, '#f43f5e', 0.65);
        _r(19, 17, 3, 1, '#f43f5e', 0.65);
      case FaceAccessory.earring:
        final y = _config.headwear == Headwear.headphones ? 21 : 17;
        _r(4, y, 2, 2, '#f59e0b');
        _r(4, y, 1, 1, '#fef08a');
        _r(26, y, 2, 2, '#f59e0b');
        _r(27, y, 1, 1, '#fef08a');
      case FaceAccessory.none:
        return;
    }
  }

  void _brows() {
    const o = _outline;
    switch (_config.eyebrows) {
      case EyebrowStyle.intense:
        _r(8, 11, 2, 1, o);
        _r(10, 12, 3, 1, o);
        _r(18, 12, 3, 1, o);
        _r(21, 11, 2, 1, o);
      case EyebrowStyle.raised:
        _r(8, 12, 4, 1, o);
        _r(19, 10, 4, 1, o);
      case EyebrowStyle.soft:
        _r(8, 12, 3, 1, o);
        _r(10, 11, 2, 1, o);
        _r(19, 11, 2, 1, o);
        _r(20, 12, 3, 1, o);
      case EyebrowStyle.neutral:
        _r(8, 12, 4, 1, o);
        _r(19, 12, 4, 1, o);
    }
  }

  void _leftEye() {
    const o = _outline;
    final iris = avatarHex(_eye.iris);
    final pupil = avatarHex(_eye.pupil);
    switch (_config.eyes) {
      case EyeExpression.happy:
        _r(9, 15, 1, 1, o);
        _r(10, 14, 2, 1, o);
        _r(12, 15, 1, 1, o);
      case EyeExpression.cool:
        _r(9, 14, 4, 2, o);
        _r(10, 15, 2, 1, iris);
        _r(10, 15, 1, 1, _white);
      case EyeExpression.focused:
        _r(9, 15, 3, 2, o);
        _r(9, 15, 1, 1, _white);
      case EyeExpression.lashes:
        _r(8, 14, 4, 1, o);
        _r(7, 13, 1, 1, o);
        _r(9, 15, 3, 2, o);
        _r(10, 15, 2, 2, iris);
        _r(11, 16, 1, 1, pupil);
        _r(10, 15, 1, 1, _white);
      case EyeExpression.wink:
      case EyeExpression.trainer:
        _r(9, 14, 3, 3, o);
        _r(9, 15, 2, 2, iris);
        _r(10, 15, 1, 1, pupil);
        _r(9, 14, 1, 1, _white);
    }
  }

  void _rightEye() {
    const o = _outline;
    final iris = avatarHex(_eye.iris);
    final pupil = avatarHex(_eye.pupil);
    switch (_config.eyes) {
      case EyeExpression.happy:
        _r(18, 15, 1, 1, o);
        _r(19, 14, 2, 1, o);
        _r(21, 15, 1, 1, o);
      case EyeExpression.cool:
        _r(18, 14, 4, 2, o);
        _r(19, 15, 2, 1, iris);
        _r(19, 15, 1, 1, _white);
      case EyeExpression.focused:
        _r(19, 15, 3, 2, o);
        _r(19, 15, 1, 1, _white);
      case EyeExpression.wink:
        _r(18, 14, 1, 1, o);
        _r(19, 15, 4, 1, o);
      case EyeExpression.lashes:
        _r(19, 14, 4, 1, o);
        _r(23, 13, 1, 1, o);
        _r(19, 15, 3, 2, o);
        _r(19, 15, 2, 2, iris);
        _r(19, 16, 1, 1, pupil);
        _r(20, 15, 1, 1, _white);
      case EyeExpression.trainer:
        _r(19, 14, 3, 3, o);
        _r(19, 15, 2, 2, iris);
        _r(20, 15, 1, 1, pupil);
        _r(19, 14, 1, 1, _white);
    }
  }

  void _beardMouthSlot() {
    const o = _outline;
    switch (_config.mouth) {
      case MouthExpression.grin:
        _r(12, 19, 8, 2, o);
        _r(13, 19, 6, 1, _white);
      case MouthExpression.smirk:
      case MouthExpression.smile:
        _r(13, 19, 6, 2, o);
        _r(14, 19, 4, 1, _red);
      case MouthExpression.lipstick:
        _r(13, 19, 6, 2, o);
        _r(14, 19, 4, 1, _lip);
      case MouthExpression.neutral:
        _r(13, 19, 6, 1, o);
    }
  }

  void _facialHair() {
    const o = _outline;
    switch (_config.facialHair) {
      case FacialHair.shaved:
      case FacialHair.stubble:
        const dots = [
          (12, 18),
          (14, 18),
          (17, 18),
          (19, 18),
          (7, 18),
          (8, 19),
          (7, 20),
          (9, 21),
          (24, 18),
          (23, 19),
          (24, 20),
          (22, 21),
          (11, 21),
          (13, 21),
          (15, 21),
          (18, 21),
          (20, 21),
          (10, 22),
          (12, 22),
          (14, 22),
          (17, 22),
          (19, 22),
          (21, 22),
          (11, 23),
          (13, 23),
          (15, 23),
          (18, 23),
          (12, 24),
          (14, 24),
          (17, 24),
        ];
        _shapes.add(
          AvatarGroup(o, 0.35, [for (final (x, y) in dots) (x, y, 1, 1)]),
        );
      case FacialHair.mustache:
        _r(11, 18, 10, 2, o);
        _r(12, 18, 8, 1, _hairBase);
        _r(10, 19, 1, 1, o);
        _r(21, 19, 1, 1, o);
      case FacialHair.lightBeard:
        _r(6, 16, 2, 6, o);
        _r(7, 17, 1, 4, _hairBase);
        _r(24, 16, 2, 6, o);
        _r(24, 17, 1, 4, _hairBase);
        _r(8, 21, 3, 2, o);
        _r(8, 21, 2, 1, _hairBase);
        _r(21, 21, 3, 2, o);
        _r(22, 21, 2, 1, _hairBase);
        _r(10, 23, 12, 2, o);
        _r(11, 23, 10, 1, _hairBase);
        _r(12, 24, 8, 1, o);
        _r(11, 18, 10, 2, o);
        _r(12, 18, 8, 2, _hairBase);
        _r(10, 19, 1, 1, o);
        _r(21, 19, 1, 1, o);
        _r(13, 18, 2, 1, _hairHighlight);
        _r(17, 18, 2, 1, _hairHighlight);
      case FacialHair.beard:
        _r(6, 16, 2, 6, o);
        _r(7, 17, 1, 5, _hairBase);
        _r(24, 16, 2, 6, o);
        _r(24, 17, 1, 5, _hairBase);
        _r(7, 21, 18, 4, o);
        _r(8, 21, 16, 3, _hairBase);
        _r(9, 24, 14, 2, o);
        _r(10, 24, 12, 1, _hairBase);
        _r(11, 25, 10, 1, o);
        _r(10, 18, 12, 2, o);
        _r(11, 18, 10, 1, _hairBase);
        _r(10, 19, 1, 1, o);
        _r(21, 19, 1, 1, o);
        _r(12, 19, 8, 2, _skinBase);
        _beardMouthSlot();
      case FacialHair.none:
        return;
    }
  }

  void _mouth() {
    if (_config.facialHair == FacialHair.beard) return;
    const o = _outline;
    switch (_config.mouth) {
      case MouthExpression.smirk:
        _r(14, 22, 4, 1, o);
        _r(18, 21, 2, 1, o);
      case MouthExpression.grin:
        _r(13, 20, 6, 3, o);
        _r(14, 20, 4, 2, _white);
        _r(14, 22, 4, 1, _red);
      case MouthExpression.neutral:
        _r(14, 21, 4, 1, o);
      case MouthExpression.lipstick:
        _r(13, 21, 1, 1, o);
        _r(18, 21, 1, 1, o);
        _r(14, 21, 4, 1, _lip);
        _r(14, 22, 4, 1, _lipShadow);
      case MouthExpression.smile:
        _r(13, 21, 1, 1, o);
        _r(14, 22, 4, 1, o);
        _r(18, 21, 1, 1, o);
    }
  }

  void _crown() {
    const o = _outline;
    if (!_hasHat) {
      _r(8, 3, 16, 1, o);
      _r(6, 4, 20, 1, o);
      _r(9, 4, 14, 1, _hairBase);
    }
    _r(5, 5, 22, 6, o);
    _r(7, 4, 18, 1, _hasHat ? o : _hairBase);
    _r(6, 5, 20, 5, _hairBase);
    _r(9, 5, 10, 1, _hairHighlight);
    _r(8, 6, 4, 1, _hairHighlight);
  }

  void _sweptFringe() {
    const o = _outline;
    _r(6, 10, 10, 1, _hairBase);
    _r(6, 11, 6, 1, _hairBase);
    _r(6, 12, 3, 1, _hairBase);
    _r(16, 10, 1, 1, o);
    _r(12, 11, 4, 1, o);
    _r(9, 12, 3, 1, o);
    _r(7, 13, 2, 1, o);
    _r(17, 9, 9, 1, _hairBase);
    _r(17, 10, 8, 1, o);
    _r(24, 10, 2, 1, _hairBase);
    _r(16, 9, 1, 1, _hairShadow);
  }

  void _sideLocks(int bottom, {required bool wavy}) {
    const o = _outline;
    final len = bottom - 9;
    if (!wavy) {
      _r(3, 9, 4, len + 1, o);
      _r(25, 9, 4, len + 1, o);
      _r(4, 9, 2, len, _hairBase);
      _r(26, 9, 2, len, _hairBase);
      _r(4, 10, 1, len - 4, _hairHighlight);
      _r(27, 12, 1, len - 4, _hairShadow);
    } else {
      for (var y = 9; y < bottom; y += 3) {
        final off = ((y - 9) ~/ 3) % 2 == 1 ? -1 : 0;
        final h = bottom - y < 3 ? bottom - y : 3;
        _r(3 + off, y, 4, h + 1, o);
        _r(25 - off, y, 4, h + 1, o);
      }
      for (var y = 9; y < bottom; y += 3) {
        final off = ((y - 9) ~/ 3) % 2 == 1 ? -1 : 0;
        final h = bottom - y < 3 ? bottom - y : 3;
        _r(4 + off, y, 2, h, _hairBase);
        _r(26 - off, y, 2, h, _hairBase);
        _r(4 + off, y, 1, h, _hairHighlight);
        _r(27 - off, y, 1, h, _hairShadow);
        if (off == -1) {
          _r(5, y, 1, h, _hairBase);
          _r(26, y, 1, h, _hairBase);
        }
      }
    }
    _r(6, 9, 1, 4, _hairBase);
    _r(25, 9, 1, 3, _hairBase);
  }

  void _feminineFront() {
    const o = _outline;
    switch (_config.hairStyle) {
      case HairStyle.long:
        _crown();
        _sideLocks(29, wavy: false);
        _sweptFringe();
      case HairStyle.wavy:
        _crown();
        _sideLocks(29, wavy: true);
        _sweptFringe();
      case HairStyle.bob:
        _crown();
        _r(3, 9, 5, 14, o);
        _r(24, 9, 5, 14, o);
        _r(4, 9, 3, 13, _hairBase);
        _r(25, 9, 3, 13, _hairBase);
        _r(4, 22, 3, 1, o);
        _r(25, 22, 3, 1, o);
        _r(7, 22, 1, 1, o);
        _r(24, 22, 1, 1, o);
        _r(4, 10, 1, 10, _hairHighlight);
        _r(27, 11, 1, 10, _hairShadow);
        _r(6, 10, 20, 1, _hairBase);
        _r(7, 11, 18, 1, o);
        _r(6, 11, 1, 1, _hairBase);
        _r(25, 11, 1, 1, _hairBase);
        _r(10, 10, 1, 1, _hairShadow);
        _r(15, 10, 1, 1, _hairShadow);
        _r(20, 10, 1, 1, _hairShadow);
      case HairStyle.braids:
        _crown();
        _r(6, 9, 1, 4, _hairBase);
        _r(25, 9, 1, 4, _hairBase);
        _r(5, 9, 1, 5, o);
        _r(26, 9, 1, 5, o);
        for (final bx in const [3, 25]) {
          _r(bx, 12, 4, 16, o);
          for (var y = 13; y < 27; y += 3) {
            _r(bx + 1, y, 2, 2, _hairBase);
            _r(bx + 1, y, 1, 1, _hairHighlight);
          }
          _r(bx + 1, 27, 2, 2, o);
          _r(bx + 1, 27, 2, 1, _hairShadow);
          _r(bx + 1, 29, 2, 1, o);
        }
        _sweptFringe();
      case HairStyle.ponytail:
        _crown();
        _r(4, 9, 3, 6, o);
        _r(5, 9, 2, 5, _hairBase);
        _r(25, 9, 3, 4, o);
        _r(25, 9, 2, 3, _hairBase);
        _sweptFringe();
      case HairStyle.bun:
        if (!_hasTopHeadwear) {
          _r(12, 0, 8, 1, o);
          _r(11, 1, 10, 3, o);
          _r(12, 1, 8, 2, _hairBase);
          _r(13, 1, 3, 1, _hairHighlight);
          _r(13, 3, 6, 1, _tie);
        }
        _crown();
        _r(4, 9, 3, 6, o);
        _r(5, 9, 2, 5, _hairBase);
        _r(25, 9, 3, 6, o);
        _r(25, 9, 2, 5, _hairBase);
        _r(6, 10, 20, 1, _hairBase);
        _r(6, 11, 4, 1, _hairBase);
        _r(22, 11, 4, 1, _hairBase);
        _r(10, 11, 12, 1, o);
        _r(7, 12, 3, 1, o);
        _r(22, 12, 3, 1, o);
        _r(4, 15, 2, 4, o);
        _r(5, 14, 1, 4, _hairBase);
        _r(26, 15, 2, 4, o);
        _r(26, 14, 1, 4, _hairBase);
      case HairStyle.trainer:
      case HairStyle.spiky:
      case HairStyle.messy:
      case HairStyle.sidePart:
      case HairStyle.curly:
      case HairStyle.buzz:
        return;
    }
  }

  void _hairFront() {
    if (feminineHairStyles.contains(_config.hairStyle)) {
      _feminineFront();
      return;
    }
    const o = _outline;
    final hasHeadwearExceptBandana =
        _config.headwear != Headwear.none &&
        _config.headwear != Headwear.bandana &&
        _config.headwear != Headwear.bow &&
        _config.headwear != Headwear.flowerClip;
    switch (_config.hairStyle) {
      case HairStyle.spiky:
        if (!hasHeadwearExceptBandana) {
          _r(8, 2, 3, 3, o);
          _r(9, 3, 1, 2, _hairBase);
          _r(13, 1, 4, 4, o);
          _r(14, 2, 2, 3, _hairBase);
          _r(14, 2, 1, 2, _hairHighlight);
          _r(19, 2, 4, 3, o);
          _r(20, 3, 2, 2, _hairBase);
          _r(24, 4, 3, 3, o);
          _r(24, 5, 2, 2, _hairBase);
        }
        _r(5, 5, 22, 6, o);
        _r(6, 5, 20, 6, _hairBase);
        _r(8, 6, 15, 2, _hairHighlight);
        _r(6, 9, 3, 4, o);
        _r(7, 9, 2, 3, _hairBase);
        _r(7, 12, 1, 1, o);
        _r(13, 8, 5, 3, o);
        _r(14, 8, 3, 2, _hairBase);
        _r(23, 9, 3, 4, o);
        _r(23, 9, 2, 3, _hairBase);
        _r(24, 12, 1, 1, o);
      case HairStyle.messy:
        if (!_hasHat) {
          _r(7, 3, 3, 3, o);
          _r(8, 4, 1, 2, _hairBase);
          _r(11, 2, 4, 4, o);
          _r(12, 3, 2, 3, _hairBase);
          _r(17, 2, 4, 4, o);
          _r(18, 3, 2, 3, _hairBase);
          _r(22, 3, 4, 3, o);
          _r(23, 4, 2, 2, _hairBase);
        }
        _r(5, 5, 22, 7, o);
        _r(6, 6, 20, 6, _hairBase);
        _r(6, 9, 4, 4, o);
        _r(7, 9, 2, 3, _hairBase);
        _r(12, 8, 7, 3, o);
        _r(13, 8, 5, 2, _hairBase);
        _r(22, 9, 4, 4, o);
        _r(23, 9, 2, 3, _hairBase);
      case HairStyle.sidePart:
        if (!_hasHat) _r(8, 3, 16, 4, o);
        _r(6, 5, 20, 6, o);
        _r(9, 4, 14, 4, _hairBase);
        _r(7, 5, 18, 6, _hairBase);
        _r(9, 5, 12, 2, _hairHighlight);
        _r(6, 9, 4, 5, o);
        _r(7, 9, 2, 4, _hairBase);
        _r(10, 8, 10, 3, o);
        _r(10, 8, 9, 2, _hairBase);
        _r(23, 9, 3, 3, o);
        _r(23, 9, 2, 2, _hairBase);
      case HairStyle.curly:
        if (!_hasHat) {
          _r(7, 2, 5, 4, o);
          _r(8, 3, 3, 3, _hairBase);
          _r(13, 2, 5, 4, o);
          _r(14, 3, 3, 3, _hairBase);
          _r(19, 2, 5, 4, o);
          _r(20, 3, 3, 3, _hairBase);
        }
        _r(5, 5, 22, 7, o);
        _r(6, 6, 20, 6, _hairBase);
        _r(4, 8, 4, 5, o);
        _r(5, 9, 2, 4, _hairBase);
        _r(24, 8, 4, 5, o);
        _r(25, 9, 2, 4, _hairBase);
        _r(9, 9, 14, 2, o);
        _r(10, 9, 12, 1, _hairBase);
      case HairStyle.buzz:
        _r(7, 5, 18, 5, o);
        _r(6, 7, 20, 4, o);
        _r(8, 6, 16, 4, _hairBase);
        _r(7, 7, 18, 3, _hairBase);
        _r(8, 8, 16, 1, _hairHighlight, 0.6);
        _r(6, 9, 2, 4, o);
        _r(7, 9, 1, 3, _hairBase);
        _r(24, 9, 2, 4, o);
        _r(24, 9, 1, 3, _hairBase);
      case HairStyle.trainer:
      case HairStyle.long:
      case HairStyle.wavy:
      case HairStyle.ponytail:
      case HairStyle.bun:
      case HairStyle.bob:
      case HairStyle.braids:
        if (!_hasHat) {
          _r(9, 3, 2, 2, o);
          _r(15, 3, 3, 2, o);
          _r(23, 4, 2, 2, o);
        }
        _r(6, 5, 20, 7, o);
        _r(5, 7, 22, 6, o);
        _r(7, 5, 18, 6, _hairBase);
        _r(6, 7, 20, 5, _hairBase);
        _r(8, 6, 15, 2, _hairHighlight);
        _r(5, 8, 3, 9, o);
        _r(6, 8, 2, 8, _hairBase);
        _r(24, 8, 3, 9, o);
        _r(24, 8, 2, 8, _hairBase);
        _r(6, 9, 3, 4, o);
        _r(7, 9, 2, 3, _hairBase);
        _r(10, 8, 4, 3, o);
        _r(11, 8, 3, 2, _hairBase);
        _r(16, 8, 4, 3, o);
        _r(17, 8, 3, 2, _hairBase);
        _r(23, 9, 3, 4, o);
        _r(23, 9, 2, 3, _hairBase);
    }
  }

  void _headwear() {
    const o = _outline;
    final base = avatarHex(_hw.base);
    final shadow = avatarHex(_hw.shadow);
    final accent = avatarHex(_hw.accent);
    switch (_config.headwear) {
      case Headwear.trainerCap:
        _r(5, 3, 22, 7, o);
        _r(6, 4, 20, 6, base);
        _r(11, 4, 10, 5, accent);
        _r(14, 5, 4, 3, base);
        _r(4, 9, 24, 3, o);
        _r(5, 9, 22, 2, shadow);
      case Headwear.beanie:
        _r(5, 2, 22, 8, o);
        _r(6, 3, 20, 7, base);
        _r(9, 3, 14, 2, accent);
        _r(4, 8, 24, 4, o);
        _r(5, 9, 22, 2, shadow);
        _r(14, 1, 4, 3, o);
        _r(15, 1, 2, 2, accent);
      case Headwear.headphones:
        _r(6, 2, 20, 4, o);
        _r(7, 3, 18, 2, accent);
        _r(2, 11, 5, 11, o);
        _r(3, 12, 3, 9, base);
        _r(3, 15, 3, 3, accent);
        _r(25, 11, 5, 11, o);
        _r(26, 12, 3, 9, base);
        _r(26, 15, 3, 3, accent);
      case Headwear.bandana:
        _r(5, 7, 22, 4, o);
        _r(6, 8, 20, 3, base);
        _r(10, 8, 12, 1, accent);
        _r(2, 8, 4, 7, o);
        _r(3, 9, 2, 5, shadow);
      case Headwear.bow:
        _r(18, 1, 4, 7, o);
        _r(26, 1, 4, 7, o);
        _r(21, 2, 6, 5, o);
        _r(19, 2, 2, 5, base);
        _r(21, 3, 2, 3, base);
        _r(25, 3, 2, 3, base);
        _r(27, 2, 2, 5, base);
        _r(19, 5, 2, 1, shadow);
        _r(27, 5, 2, 1, shadow);
        _r(19, 2, 1, 2, accent, 0.7);
        _r(27, 2, 1, 1, accent, 0.7);
        _r(23, 3, 2, 3, shadow);
        _r(23, 3, 1, 1, base);
      case Headwear.flowerClip:
        _r(5, 4, 3, 1, o);
        _r(4, 5, 5, 1, o);
        _r(3, 6, 7, 3, o);
        _r(4, 9, 5, 1, o);
        _r(5, 10, 3, 1, o);
        _r(5, 5, 3, 5, base);
        _r(4, 6, 5, 3, base);
        _r(6, 5, 1, 1, shadow);
        _r(6, 9, 1, 1, shadow);
        _r(4, 7, 1, 1, shadow);
        _r(8, 7, 1, 1, shadow);
        _r(5, 5, 1, 1, accent, 0.7);
        _r(6, 7, 1, 1, '#facc15');
      case Headwear.none:
        return;
    }
  }

  void _glassesLayer() {
    const o = _outline;
    final lens = avatarHex(_glasses.lens);
    final glint = avatarHex(_glasses.glint);
    switch (_config.glasses) {
      case Glasses.pixelShades:
        _r(6, 13, 20, 5, o);
        _r(7, 14, 18, 3, lens);
        _r(8, 14, 2, 1, glint);
        _r(10, 15, 2, 1, glint);
        _r(18, 14, 2, 1, glint);
        _r(20, 15, 2, 1, glint);
      case Glasses.retroRound:
        _r(8, 12, 6, 1, o);
        _r(7, 13, 8, 5, o);
        _r(8, 18, 6, 1, o);
        _r(9, 13, 4, 1, _white, 0.35);
        _r(8, 14, 6, 3, _white, 0.35);
        _r(9, 17, 4, 1, _white, 0.35);
        _r(9, 14, 1, 2, _white);
        _r(18, 12, 6, 1, o);
        _r(17, 13, 8, 5, o);
        _r(18, 18, 6, 1, o);
        _r(19, 13, 4, 1, _white, 0.35);
        _r(18, 14, 6, 3, _white, 0.35);
        _r(19, 17, 4, 1, _white, 0.35);
        _r(19, 14, 1, 2, _white);
        _r(14, 14, 4, 2, o);
      case Glasses.vrVisor:
        _r(5, 13, 22, 5, o);
        _r(6, 14, 20, 3, '#0f172a');
        _r(7, 14, 18, 2, '#38bdf8');
        _r(8, 14, 3, 1, '#e0f2fe');
      case Glasses.none:
        return;
    }
  }

  void _aura() {
    if (_config.aura != AuraEffect.sparkles) return;
    _shapes.add(
      const AvatarGroup(_white, 0.9, [
        (3, 6, 1, 2),
        (2, 7, 3, 1),
        (28, 5, 1, 2),
        (27, 6, 3, 1),
        (4, 24, 1, 2),
        (3, 25, 3, 1),
        (27, 23, 1, 2),
        (26, 24, 3, 1),
      ]),
    );
  }
}
