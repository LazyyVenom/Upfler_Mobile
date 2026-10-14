import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';
import '../theme/ui_tokens.dart';

class UiProgressRing extends StatelessWidget {
  const UiProgressRing({
    super.key,
    required this.value,
    this.max = 100,
    this.size = 36,
    this.stroke = UiBorder.thick + UiBorder.width,
    this.color,
    this.track,
    this.child,
  });

  final num value;
  final num max;
  final double size;
  final double stroke;
  final Color? color;
  final Color? track;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final fraction = max > 0 ? (value / max).clamp(0, 1).toDouble() : 0.0;

    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _UiProgressRingPainter(
          fraction: fraction,
          stroke: stroke,
          color: color ?? ui.accent,
          track: track ?? ui.surfaceOverlay,
        ),
        child: child == null ? null : Center(child: child),
      ),
    );
  }
}

class _UiProgressRingPainter extends CustomPainter {
  const _UiProgressRingPainter({
    required this.fraction,
    required this.stroke,
    required this.color,
    required this.track,
  });

  final double fraction;
  final double stroke;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final inset = stroke / 2;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(inset);
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawArc(arcRect, 0, math.pi * 2, false, trackPaint);
    if (fraction <= 0) return;
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      math.pi * 2 * fraction,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_UiProgressRingPainter old) {
    return old.fraction != fraction ||
        old.stroke != stroke ||
        old.color != color ||
        old.track != track;
  }
}
