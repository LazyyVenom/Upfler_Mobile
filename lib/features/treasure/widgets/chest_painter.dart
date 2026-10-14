import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_sprites.dart';

const _shadowColor = Color(0xFF000000);
const _chestOpeningThreshold = 0.4;
const _chestLidRise = 20.0;
const _chestLidAngle = 16.0;

final class ChestPainter extends CustomPainter {
  const ChestPainter({required this.tier, required this.openness});

  final ChestTier tier;
  final double openness;

  @override
  void paint(Canvas canvas, Size size) {
    final sprite = chestSprites[tier]!;
    final lift = openness.clamp(0.0, 1.0);
    canvas.save();
    canvas.scale(size.width / 120, size.height / 120);
    _drawOval(
      canvas,
      const Offset(60, 106),
      sprite.shadowRx,
      sprite.shadowRy,
      _shadowColor.withValues(alpha: sprite.shadowOpacity),
    );
    if (lift > 0) {
      _drawOval(
        canvas,
        const Offset(60, 52),
        sprite.glowRx,
        sprite.glowRy,
        Color(sprite.glowArgb).withValues(alpha: _glowAlpha(sprite, lift)),
      );
      for (final part in sprite.interior) {
        _drawPart(canvas, part);
      }
    }
    for (final part in sprite.body) {
      _drawPart(canvas, part);
    }
    canvas.save();
    canvas.translate(0, -_chestLidRise * lift);
    canvas.translate(24, 56);
    canvas.rotate(-_chestLidAngle * lift * math.pi / 180);
    canvas.translate(-24, -56);
    for (final part in sprite.lid) {
      _drawPart(canvas, part);
    }
    canvas.restore();
    canvas.restore();
  }

  double _glowAlpha(ChestSprite sprite, double lift) {
    if (lift < _chestOpeningThreshold) {
      return sprite.glowOpeningOpacity * (lift / _chestOpeningThreshold);
    }
    final t = (lift - _chestOpeningThreshold) / (1 - _chestOpeningThreshold);
    return sprite.glowOpeningOpacity +
        (sprite.glowOpenOpacity - sprite.glowOpeningOpacity) * t;
  }

  void _drawOval(
    Canvas canvas,
    Offset center,
    double rx,
    double ry,
    Color color,
  ) {
    canvas.drawOval(
      Rect.fromCenter(center: center, width: rx * 2, height: ry * 2),
      Paint()
        ..isAntiAlias = false
        ..color = color,
    );
  }

  void _drawPart(Canvas canvas, ChestPart part) {
    switch (part) {
      case ChestRect():
        canvas.drawRect(
          Rect.fromLTWH(part.x, part.y, part.w, part.h),
          Paint()
            ..isAntiAlias = false
            ..color = Color(part.argb),
        );
      case ChestPolygon():
        final path = Path()..addPolygon(part.points, true);
        canvas.drawPath(
          path,
          Paint()
            ..isAntiAlias = false
            ..color = Color(part.argb),
        );
    }
  }

  @override
  bool shouldRepaint(ChestPainter oldDelegate) =>
      oldDelegate.tier != tier || oldDelegate.openness != openness;
}
