import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui_colors.dart';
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: active ? ui.accent : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 18,
                child: Center(child: FaIcon(icon, size: 16, color: foreground)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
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
