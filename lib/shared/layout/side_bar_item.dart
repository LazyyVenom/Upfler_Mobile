import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'nav_count_badge.dart';

class SideBarItem extends StatelessWidget {
  const SideBarItem({
    super.key,
    required this.title,
    required this.icon,
    required this.active,
    required this.onTap,
    this.count = 0,
  });

  final String title;
  final FaIconData icon;
  final bool active;
  final VoidCallback onTap;
  final int count;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final foreground = active ? ui.accentContrast : ui.textMuted;
    return Semantics(
      button: true,
      selected: active,
      label: title,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s3_5,
            vertical: UiSpace.s2_5,
          ),
          decoration: BoxDecoration(
            color: active ? ui.accent : null,
            borderRadius: UiRadius.brXl,
          ),
          child: Row(
            children: [
              SizedBox(
                width: UiIconSize.xl,
                child: Center(
                  child: FaIcon(icon, size: UiIconSize.lg, color: foreground),
                ),
              ),
              const SizedBox(width: UiSpace.s3),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text(
                    UiTextSize.sm,
                    weight: active ? UiWeight.semibold : UiWeight.medium,
                    color: foreground,
                  ),
                ),
              ),
              if (count > 0) NavCountBadge(count: count),
            ],
          ),
        ),
      ),
    );
  }
}
