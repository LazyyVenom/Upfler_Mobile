import 'package:flutter/material.dart';

import '../widgets/ui_badge.dart';

class NavCountBadge extends StatelessWidget {
  const NavCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return UiBadge(
      label: count > 99 ? '99+' : '$count',
      size: UiBadgeSize.xs,
      pill: true,
    );
  }
}
