import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/moderation/utils/moderation_actions.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_menu.dart';

class ModerationMenuButton extends StatelessWidget {
  const ModerationMenuButton({
    super.key,
    required this.username,
    required this.reportTarget,
    required this.reportLabel,
    required this.blockLabel,
    this.onBlocked,
    this.size = UiButtonSize.xs,
  });

  final String username;
  final ReportTarget reportTarget;
  final String reportLabel;
  final String blockLabel;
  final VoidCallback? onBlocked;
  final UiButtonSize size;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (anchor) => UiButton(
        iconOnly: true,
        variant: UiButtonVariant.ghost,
        size: size,
        semanticLabel: 'More options',
        leftIcon: const FaIcon(FontAwesomeIcons.ellipsis, size: UiIconSize.sm),
        onPressed: () => showUiMenu(
          anchor,
          items: [
            UiMenuItem(
              label: reportLabel,
              icon: const FaIcon(FontAwesomeIcons.flag, size: UiIconSize.sm),
              onSelected: () =>
                  startReport(context, reportTarget, title: reportLabel),
            ),
            UiMenuItem(
              label: blockLabel,
              icon: const FaIcon(FontAwesomeIcons.ban, size: UiIconSize.sm),
              destructive: true,
              onSelected: () =>
                  startBlock(context, username, onBlocked: onBlocked),
            ),
          ],
        ),
      ),
    );
  }
}
