import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';

const _heartRed = Color(0xFFF43F5E);
const _eyeWhite = Color(0xFFFFFFFF);
const _zzzLarge = Color(0xFF60A5FA);
const _zzzSmall = Color(0xFF93C5FD);

final class PixelPetPainter extends CustomPainter {
  const PixelPetPainter({
    required this.speciesId,
    required this.stage,
    required this.mood,
  });

  final String speciesId;
  final PetStage stage;
  final PetMood mood;

  @override
  void paint(Canvas canvas, Size size) {
    final palette =
        petPalettes[speciesId] ?? petPalettes[petFallbackSpeciesId]!;
    final sprite =
        (petSprites[speciesId] ?? petSprites[petFallbackSpeciesId]!)[stage]!;
    canvas.save();
    canvas.scale(size.width / 32, size.height / 32);
    for (final part in sprite.parts) {
      switch (part) {
        case PixelRect():
          _drawRect(canvas, part, palette);
        case PixelEye():
          _drawEye(canvas, part.x, part.y, Color(part.argb), palette);
      }
    }
    if (mood == PetMood.sleepy) {
      _drawZzz(canvas);
    }
    canvas.restore();
  }

  void _drawRect(Canvas canvas, PixelRect rect, PetPalette palette) {
    final base = rect.tone != null
        ? _tone(palette, rect.tone!)
        : Color(rect.argb!);
    final paint = Paint()
      ..isAntiAlias = false
      ..color = base.withValues(alpha: rect.opacity);
    final box = Rect.fromLTWH(
      rect.x.toDouble(),
      rect.y.toDouble(),
      rect.w.toDouble(),
      rect.h.toDouble(),
    );
    if (rect.rotation == 0) {
      canvas.drawRect(box, paint);
      return;
    }
    canvas.save();
    canvas.translate(rect.pivotX, rect.pivotY);
    canvas.rotate(rect.rotation * math.pi / 180);
    canvas.translate(-rect.pivotX, -rect.pivotY);
    canvas.drawRect(box, paint);
    canvas.restore();
  }

  void _drawEye(
    Canvas canvas,
    int x,
    int y,
    Color eyeColor,
    PetPalette palette,
  ) {
    switch (mood) {
      case PetMood.sleepy:
        _fill(canvas, x, y + 1, 3, 1, palette.dark);
      case PetMood.ecstatic:
        _fill(canvas, x, y, 3, 1, palette.dark);
        _fill(canvas, x - 1, y + 1, 1, 1, palette.dark);
        _fill(canvas, x + 3, y + 1, 1, 1, palette.dark);
        _fill(canvas, x - 1, y + 3, 3, 1, _heartRed, opacity: 0.8);
      case PetMood.hungry:
      case PetMood.content:
        _fill(canvas, x, y, 3, 3, palette.dark);
        _fill(canvas, x, y, 2, 2, eyeColor);
        _fill(canvas, x, y, 1, 1, _eyeWhite);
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

  void _drawZzz(Canvas canvas) {
    _drawText(canvas, 'Z', const Offset(24, 6), 5, _zzzLarge);
    _drawText(canvas, 'z', const Offset(28, 3), 3.5, _zzzSmall);
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset origin,
    double fontSize,
    Color color,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, origin);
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
      oldDelegate.mood != mood;
}
