import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';

const _heartRed = Color(0xFFF43F5E);
const _heartDeep = Color(0xFFBE123C);
const _heartShine = Color(0xFFFFE4E6);
const _eyeWhite = Color(0xFFFFFFFF);
const _zzzLarge = Color(0xFF60A5FA);
const _zzzSmall = Color(0xFF93C5FD);
const _shadow = Color(0xFF000000);
const _treat = Color(0xFFD97706);
const _treatLight = Color(0xFFFBBF24);
const _treatEdge = Color(0xFF78350F);
const _treatChip = Color(0xFF451A03);

const _bigZ = ['#####', '...#.', '..#..', '.#...', '#####'];
const _smallZ = ['####', '..#.', '.#..', '####'];
const _heart = ['rr.rr', 'rwrrr', 'rrrrd', '.rrd.', '..d..'];
const _smallHeart = ['r.r', 'rrd', '.d.'];
const _treatBites = [
  ['.dddd.', 'dhhmmd', 'dhcmmd', 'dmmmcd', 'dmcmmd', '.dddd.'],
  ['.ddd..', 'dhhd..', 'dhcmd.', 'dmmmcd', 'dmcmmd', '.dddd.'],
  ['.dd...', 'dhd...', 'dhd...', 'dmmd..', 'dmcmd.', '.ddd..'],
];

const _hopOffsets = [0, -2, -3, -2];
const _biteSteps = [0, 1, 1, 2];

extension PetAnimTiming on PetAnim {
  int get frameCount => switch (this) {
    PetAnim.idle => 2,
    PetAnim.happy => 4,
    PetAnim.eating => 4,
    PetAnim.sleeping => 2,
  };

  Duration get frameDuration => switch (this) {
    PetAnim.idle => const Duration(milliseconds: 560),
    PetAnim.happy => const Duration(milliseconds: 120),
    PetAnim.eating => const Duration(milliseconds: 220),
    PetAnim.sleeping => const Duration(milliseconds: 900),
  };
}

enum _EyeStyle { open, closed, smile }

final class PixelPetPainter extends CustomPainter {
  const PixelPetPainter({
    required this.speciesId,
    required this.stage,
    required this.mood,
    this.anim = PetAnim.idle,
    this.frame = 0,
    this.eyesClosed = false,
  });

  final String speciesId;
  final PetStage stage;
  final PetMood mood;
  final PetAnim anim;
  final int frame;
  final bool eyesClosed;

  @override
  void paint(Canvas canvas, Size size) {
    final palette =
        petPalettes[speciesId] ?? petPalettes[petFallbackSpeciesId]!;
    final sprite =
        (petSprites[speciesId] ?? petSprites[petFallbackSpeciesId]!)[stage]!;
    final step = frame % anim.frameCount;
    final hop = anim == PetAnim.happy ? _hopOffsets[step] : 0;
    final breathe = switch (anim) {
      PetAnim.idle || PetAnim.sleeping => step,
      PetAnim.happy => step == 0 ? 1 : 0,
      PetAnim.eating => step.isOdd ? 1 : 0,
    };
    final eyes = _eyeStyle(step);
    final blush =
        anim == PetAnim.happy ||
        (anim == PetAnim.idle && mood == PetMood.ecstatic);

    canvas.save();
    canvas.scale(size.width / 32, size.height / 32);
    _drawShadow(canvas, sprite.shadow, hop);
    canvas.save();
    canvas.translate(0, hop.toDouble());
    _drawBody(canvas, sprite, palette, breathe, eyes, blush);
    if (anim == PetAnim.eating) {
      canvas.translate(0, breathe.toDouble());
      _drawFood(canvas, sprite.mouth, step);
    }
    canvas.restore();
    if (anim == PetAnim.happy) {
      _drawHearts(canvas, sprite.crown, step);
    }
    if (anim == PetAnim.sleeping) {
      _drawZzz(canvas, sprite.crown, step);
    } else if (mood == PetMood.sleepy && anim == PetAnim.idle) {
      _drawZzz(canvas, sprite.crown, 0);
    }
    canvas.restore();
  }

  _EyeStyle _eyeStyle(int step) => eyesClosed
      ? _EyeStyle.closed
      : switch (anim) {
          PetAnim.sleeping => _EyeStyle.closed,
          PetAnim.happy => _EyeStyle.smile,
          PetAnim.eating => step.isOdd ? _EyeStyle.smile : _EyeStyle.open,
          PetAnim.idle => switch (mood) {
            PetMood.sleepy => _EyeStyle.closed,
            PetMood.ecstatic => _EyeStyle.smile,
            PetMood.hungry || PetMood.content => _EyeStyle.open,
          },
        };

  void _drawShadow(Canvas canvas, PixelSpan shadow, int hop) {
    final inset = hop.abs() ~/ 2 + 1;
    _fill(
      canvas,
      shadow.x + inset,
      shadow.y,
      shadow.w - inset * 2,
      1,
      _shadow,
      opacity: 0.16,
    );
  }

  void _drawBody(
    Canvas canvas,
    PixelSprite sprite,
    PetPalette palette,
    int breathe,
    _EyeStyle eyes,
    bool blush,
  ) {
    if (breathe == 0) {
      _drawParts(canvas, sprite, palette, eyes, blush);
      return;
    }
    final legY = sprite.legY.toDouble();
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(-4, legY, 36, 36));
    _drawParts(canvas, sprite, palette, eyes, blush);
    canvas.restore();
    canvas.save();
    canvas.translate(0, breathe.toDouble());
    canvas.clipRect(Rect.fromLTRB(-4, -8, 36, legY));
    _drawParts(canvas, sprite, palette, eyes, blush);
    canvas.restore();
  }

  void _drawParts(
    Canvas canvas,
    PixelSprite sprite,
    PetPalette palette,
    _EyeStyle eyes,
    bool blush,
  ) {
    for (final part in sprite.parts) {
      switch (part) {
        case PixelRect():
          final color = part.tone != null
              ? _tone(palette, part.tone!)
              : Color(part.argb!);
          _fill(
            canvas,
            part.x,
            part.y,
            part.w,
            part.h,
            color,
            opacity: part.opacity,
          );
        case PixelEye():
          _drawEye(canvas, part, palette, eyes, blush);
      }
    }
  }

  void _drawEye(
    Canvas canvas,
    PixelEye eye,
    PetPalette palette,
    _EyeStyle style,
    bool blush,
  ) {
    final x = eye.x;
    final y = eye.y;
    switch (style) {
      case _EyeStyle.closed:
        _fill(canvas, x, y + 2, 3, 1, palette.dark);
        _fill(canvas, x - 1, y + 1, 1, 1, palette.dark);
      case _EyeStyle.smile:
        _fill(canvas, x, y, 3, 1, palette.dark);
        _fill(canvas, x - 1, y + 1, 1, 1, palette.dark);
        _fill(canvas, x + 3, y + 1, 1, 1, palette.dark);
      case _EyeStyle.open:
        _fill(canvas, x, y, 3, 3, palette.dark);
        _fill(canvas, x + 1, y, 2, 2, Color(eye.argb));
        _fill(canvas, x + 1, y, 1, 1, _eyeWhite);
    }
    if (blush) {
      _fill(canvas, x - 1, y + 3, 2, 1, _heartRed, opacity: 0.7);
    }
  }

  void _drawHearts(Canvas canvas, PixelPoint crown, int step) {
    _glyph(canvas, _heart, crown.x + 1, crown.y - 1 - step, {
      'r': _heartRed,
      'w': _heartShine,
      'd': _heartDeep,
    });
    if (step >= 2) {
      _glyph(canvas, _smallHeart, crown.x - 4, crown.y + 3 - step, {
        'r': _heartRed,
        'd': _heartDeep,
      });
    }
  }

  void _drawFood(Canvas canvas, PixelPoint mouth, int step) {
    final rows = _treatBites[_biteSteps[step]];
    _glyph(canvas, rows, mouth.x - rows.first.length + 1, mouth.y, {
      'm': _treat,
      'h': _treatLight,
      'd': _treatEdge,
      'c': _treatChip,
    });
    if (step >= 2) {
      _fill(canvas, mouth.x - 3, mouth.y + step + 5, 1, 1, _treatLight);
      _fill(canvas, mouth.x, mouth.y + step + 6, 1, 1, _treat);
    }
  }

  void _drawZzz(Canvas canvas, PixelPoint crown, int step) {
    _glyph(canvas, _smallZ, crown.x + step, crown.y - step, {'#': _zzzSmall});
    _glyph(canvas, _bigZ, crown.x + 3 + step, crown.y - 6 - step, {
      '#': _zzzLarge,
    });
  }

  void _glyph(
    Canvas canvas,
    List<String> rows,
    int x,
    int y,
    Map<String, Color> colors,
  ) {
    final width = rows.first.length;
    final left = x.clamp(0, 32 - width);
    final top = y.clamp(0, 32 - rows.length);
    for (var row = 0; row < rows.length; row++) {
      for (var col = 0; col < width; col++) {
        final color = colors[rows[row][col]];
        if (color != null) {
          _fill(canvas, left + col, top + row, 1, 1, color);
        }
      }
    }
  }

  void _fill(
    Canvas canvas,
    int x,
    int y,
    int w,
    int h,
    Color color, {
    double opacity = 1,
  }) {
    canvas.drawRect(
      Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()),
      Paint()
        ..isAntiAlias = false
        ..color = color.withValues(alpha: opacity),
    );
  }

  Color _tone(PetPalette palette, PetTone tone) => switch (tone) {
    PetTone.dark => palette.dark,
    PetTone.primary => palette.primary,
    PetTone.secondary => palette.secondary,
    PetTone.light => palette.light,
    PetTone.accent => palette.accent,
    PetTone.aura => palette.aura,
  };

  @override
  bool shouldRepaint(PixelPetPainter oldDelegate) =>
      oldDelegate.speciesId != speciesId ||
      oldDelegate.stage != stage ||
      oldDelegate.mood != mood ||
      oldDelegate.anim != anim ||
      oldDelegate.frame != frame ||
      oldDelegate.eyesClosed != eyesClosed;
}
