import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

final class AvatarSwatch extends StatelessWidget {
  const AvatarSwatch({
    required this.color,
    required this.label,
    required this.selected,
    required this.locked,
    required this.onTap,
    this.badge,
    super.key,
  });

  final Color color;
  final String label;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final title = locked ? '$label (${badge ?? 'Locked'})' : label;
    return Tooltip(
      message: title,
      child: Semantics(
        button: true,
        selected: selected,
        label: title,
        child: UiPressable(
          onTap: onTap,
          builder: (context, pressed) => Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? ui.bold : ui.border,
                width: selected ? 2 : 1,
              ),
            ),
            child: locked
                ? Center(
                    child: FaIcon(
                      FontAwesomeIcons.lock,
                      size: UiIconSize.xs,
                      color: ui.textInverse,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
