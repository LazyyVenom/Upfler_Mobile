import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class ProfileDetailTopBar extends StatelessWidget {
  const ProfileDetailTopBar({
    super.key,
    required this.title,
    this.fallback = '/home',
  });

  final String title;
  final String fallback;

  void _back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(fallback);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s3,
        vertical: UiSpace.s2,
      ),
      child: Row(
        spacing: UiSpace.s2,
        children: [
          UiIconButton(
            icon: FaIcon(
              FontAwesomeIcons.arrowLeft,
              size: UiIconSize.md,
              color: ui.textMuted,
            ),
            semanticLabel: 'Back',
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.sm,
            onPressed: () => _back(context),
          ),
          Expanded(
            child: UiText(
              title,
              size: UiTextSize.base,
              weight: UiWeight.bold,
              color: ui.textHeading,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
