import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';

class NavCountBadge extends StatelessWidget {
  const NavCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ui.surfaceOverlay.withValues(alpha: 0.85),
        border: Border.all(color: ui.border.withValues(alpha: 0.8)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.2,
          color: ui.textSecondary,
          height: 1,
        ),
      ),
    );
  }
}
