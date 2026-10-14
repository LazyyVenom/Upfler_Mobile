import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

enum StoryRingSize { sm, md, lg }

class StoryProgressRing extends StatelessWidget {
  const StoryProgressRing({
    super.key,
    required this.percent,
    this.size = StoryRingSize.md,
    this.icon,
    this.isComplete = false,
    this.onTap,
  });

  final double percent;
  final StoryRingSize size;
  final Widget? icon;
  final bool isComplete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _StoryRingSpec.of(size);
    final clamped = percent.clamp(0, 100).toDouble();

    final ring = SizedBox.square(
      dimension: spec.outer,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: Size.square(spec.outer),
            painter: _StoryRingPainter(
              percent: clamped,
              radius: spec.radius,
              strokeWidth: spec.stroke,
              track: ui.border.withValues(alpha: 0.7),
              progress: ui.accent,
            ),
          ),
          Container(
            width: spec.inner,
            height: spec.inner,
            decoration: BoxDecoration(
              color: ui.surfaceRaised,
              shape: BoxShape.circle,
              border: Border.all(color: ui.border),
            ),
            alignment: Alignment.center,
            child: icon,
          ),
          if (isComplete)
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: UiSpace.s4,
                height: UiSpace.s4,
                decoration: BoxDecoration(
                  color: ui.accent,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.xs,
                  color: ui.accentContrast,
                ),
              ),
            ),
        ],
      ),
    );

    if (onTap == null) {
      return ring;
    }
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => AnimatedScale(
        scale: pressed ? 0.95 : 1,
        duration: UiMotion.fast,
        child: ring,
      ),
    );
  }
}

class _StoryRingSpec {
  const _StoryRingSpec({
    required this.outer,
    required this.radius,
    required this.stroke,
    required this.inner,
  });

  final double outer;
  final double radius;
  final double stroke;
  final double inner;

  static _StoryRingSpec of(StoryRingSize size) {
    return switch (size) {
      StoryRingSize.sm => const _StoryRingSpec(
        outer: 36,
        radius: 15,
        stroke: 2,
        inner: 28,
      ),
      StoryRingSize.md => const _StoryRingSpec(
        outer: 44,
        radius: 18.5,
        stroke: 2.5,
        inner: 34,
      ),
      StoryRingSize.lg => const _StoryRingSpec(
        outer: 60,
        radius: 25.5,
        stroke: 3,
        inner: 48,
      ),
    };
  }
}

class _StoryRingPainter extends CustomPainter {
  const _StoryRingPainter({
    required this.percent,
    required this.radius,
    required this.strokeWidth,
    required this.track,
    required this.progress,
  });

  final double percent;
  final double radius;
  final double strokeWidth;
  final Color track;
  final Color progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (percent <= 0) {
      return;
    }
    final progressPaint = Paint()
      ..color = progress
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * percent / 100,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_StoryRingPainter oldDelegate) {
    return oldDelegate.percent != percent ||
        oldDelegate.radius != radius ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.track != track ||
        oldDelegate.progress != progress;
  }
}
