import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.title,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final String title;
  final FaIconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = active ? ui.accent : ui.textMuted;
    return Expanded(
      child: Semantics(
        button: true,
        selected: active,
        label: title,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(icon, size: UiIconSize.xl, color: color),
              const SizedBox(height: UiSpace.s1),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text(
                  UiTextSize.s11,
                  weight: active ? UiWeight.semibold : UiWeight.medium,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
