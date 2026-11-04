import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

class UiAvatarEditBadge extends StatelessWidget {
  const UiAvatarEditBadge({
    super.key,
    required this.avatar,
    required this.onEdit,
  });

  final Widget avatar;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        Positioned(
          right: -4,
          bottom: -4,
          child: UiPressable(
            onTap: onEdit,
            builder: (context, pressed) => Semantics(
              button: true,
              label: 'Edit avatar',
              child: Container(
                key: const ValueKey('avatar-edit-badge'),
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ui.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: ui.border),
                ),
                child: FaIcon(
                  FontAwesomeIcons.pencil,
                  size: UiIconSize.xs,
                  color: ui.text,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
