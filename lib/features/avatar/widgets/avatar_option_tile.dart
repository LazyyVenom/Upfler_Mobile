import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

final class AvatarOptionTile extends StatelessWidget {
  const AvatarOptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final inset = selected ? 0.0 : UiBorder.thick - UiBorder.width;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) => Container(
          padding: EdgeInsets.fromLTRB(
            UiSpace.s1 + inset,
            UiSpace.s2 + inset,
            UiSpace.s1 + inset,
            UiSpace.s1_5 + inset,
          ),
          decoration: BoxDecoration(
            color: selected || pressed ? ui.hover : ui.surface,
            borderRadius: UiRadius.brLg,
            border: Border.all(
              color: selected ? ui.bold : ui.border,
              width: selected ? UiBorder.thick : UiBorder.width,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: UiSpace.s10,
                      height: UiSpace.s10,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: ui.surfaceInset,
                        borderRadius: UiRadius.brMd,
                      ),
                      child: child,
                    ),
                  ),
                  const SizedBox(height: UiSpace.s1_5),
                  UiText(
                    label,
                    size: UiTextSize.s10,
                    leading: UiLeading.tight,
                    weight: selected ? UiWeight.semibold : UiWeight.medium,
                    color: selected ? ui.text : ui.textMuted,
                    align: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              if (selected)
                Positioned(
                  top: -UiSpace.s1,
                  right: 0,
                  child: Container(
                    width: UiSpace.s3_5,
                    height: UiSpace.s3_5,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ui.bold,
                      shape: BoxShape.circle,
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.check,
                      size: UiIconSize.micro,
                      color: ui.textInverse,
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
