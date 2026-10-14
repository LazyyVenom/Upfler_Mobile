import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_painter.dart';

enum ChestLidState { closed, opening, open }

const _chestTransitionDuration = Duration(milliseconds: 300);

class ChestView extends StatelessWidget {
  const ChestView({
    required this.tier,
    this.state = ChestLidState.closed,
    this.size = 120,
    super.key,
  });

  final ChestTier tier;
  final ChestLidState state;
  final double size;

  @override
  Widget build(BuildContext context) {
    final target = switch (state) {
      ChestLidState.closed => 0.0,
      ChestLidState.opening => 0.4,
      ChestLidState.open => 1.0,
    };
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: target, end: target),
      duration: _chestTransitionDuration,
      curve: Curves.easeOutCubic,
      builder: (context, openness, _) => SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: ChestPainter(tier: tier, openness: openness),
        ),
      ),
    );
  }
}
