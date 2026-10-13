import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/widgets/delete_account_sheet.dart';
import 'package:upfler_mobile/features/you/widgets/you_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class DangerZoneSection extends ConsumerWidget {
  const DangerZoneSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final hasPassword = ref.watch(currentUserProvider)?.hasPassword ?? false;
    return YouSection(
      icon: FontAwesomeIcons.triangleExclamation,
      title: 'Danger Zone',
      danger: true,
      children: [
        Text(
          'Delete Account',
          style: uiTextStyle(
            context,
            fontSize: 14,
            lineHeight: 20,
            color: ui.text,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          'Permanently delete your account and all associated habit tracking, streaks, and progress.',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textMuted,
          ),
        ),
        UiButton(
          label: 'Delete Account',
          variant: UiButtonVariant.danger,
          size: UiButtonSize.md,
          fullWidth: true,
          onPressed: () async {
            final actions = ref.read(youActionsProvider);
            final deleted = await showUiSheet<bool>(
              context,
              title: 'Delete UpFler Account?',
              builder: (_) => DeleteAccountSheet(
                hasPassword: hasPassword,
                onConfirm: (password) =>
                    actions.deleteAccount(password: password),
              ),
            );
            if (deleted == true) {
              await actions.logout();
            }
          },
        ),
      ],
    );
  }
}
