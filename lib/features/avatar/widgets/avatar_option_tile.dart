import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
          padding: const EdgeInsets.all(UiSpace.s1),
          decoration: BoxDecoration(
            color: selected ? ui.hover : ui.surface,
            borderRadius: UiRadius.brLg,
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
                      borderRadius: UiRadius.brMd,
                      border: Border.all(color: ui.border),
                    ),
                    child: child,
                  ),
                  const SizedBox(height: UiSpace.s0_5),
                  UiText(
                    label,
                    size: UiTextSize.s8,
                    leading: UiLeading.tight,
                    weight: selected ? UiWeight.semibold : UiWeight.normal,
                    color: selected ? ui.text : ui.textMuted,
                    align: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                      size: UiIconSize.xs,
                      color: ui.textInverse,
                    ),
                  ),
                ),
              if (locked)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: ui.surfaceOverlay.withValues(alpha: 0.9),
                      borderRadius: UiRadius.brLg,
                    ),
                    padding: const EdgeInsets.all(UiSpace.s0_5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(
                          FontAwesomeIcons.lock,
                          size: UiIconSize.xs,
                          color: ui.accent,
                        ),
                        const SizedBox(height: UiSpace.s0_5),
                        UiText(
                          (badge ?? 'Locked').toUpperCase(),
                          size: UiTextSize.s8,
                          weight: UiWeight.bold,
                          leading: UiLeading.none,
                          tracking: UiTracking.wider,
                          color: ui.accent,
                          align: TextAlign.center,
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
