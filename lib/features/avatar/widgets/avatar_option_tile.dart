import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

final class AvatarOptionTile extends StatelessWidget {
  const AvatarOptionTile({
    required this.label,
    required this.selected,
    required this.locked,
    required this.onTap,
    required this.child,
    this.badge,
    super.key,
  });

  final String label;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;
  final Widget child;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) => Container(
          width: 64,
          height: 64,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: selected ? ui.hover : ui.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? ui.borderBold : ui.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: ui.surfaceInset,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: ui.border),
                    ),
                    child: child,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 8.5,
                      height: 1.1,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                      color: selected ? ui.text : ui.textMuted,
                    ),
                  ),
                ],
              ),
              if (selected && !locked)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ui.bold,
                      shape: BoxShape.circle,
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.check,
                      size: 7,
                      color: ui.textInverse,
                    ),
                  ),
                ),
              if (locked)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: ui.surfaceOverlay.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(2),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(
                          FontAwesomeIcons.lock,
                          size: 10,
                          color: ui.accent,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          (badge ?? 'Locked').toUpperCase(),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 7.5,
                            height: 1,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: ui.accent,
                          ),
                        ),
                      ],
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
