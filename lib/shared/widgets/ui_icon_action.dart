import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';

class UiIconAction extends StatelessWidget {
  const UiIconAction({
    super.key,
    required this.icon,
    required this.onTap,
    this.badgeCount,
    this.semanticLabel = '',
    this.color,
  });

  final FaIconData icon;
  final VoidCallback onTap;
  final int? badgeCount;
  final String semanticLabel;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final showDot = (badgeCount ?? 0) > 0;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) => SizedBox(
          width: UiSpace.s12,
          height: UiSpace.s12,
          child: Stack(
            alignment: Alignment.center,
            children: [
              FaIcon(
                icon,
                size: 18,
                color: pressed ? ui.textMuted : (color ?? ui.text),
              ),
              if (showDot)
                Positioned(
                  top: UiSpace.s3,
                  right: UiSpace.s3,
                  child: Container(
                    key: const ValueKey('ui-icon-action-dot'),
                    width: UiSpace.s2,
                    height: UiSpace.s2,
                    decoration: BoxDecoration(
                      color: ui.accent,
                      shape: BoxShape.circle,
                      border: Border.all(color: ui.base, width: 1.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
