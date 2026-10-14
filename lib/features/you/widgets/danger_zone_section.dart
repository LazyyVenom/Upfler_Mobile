import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/widgets/delete_account_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class DangerZoneSection extends ConsumerWidget {
  const DangerZoneSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final hasPassword = ref.watch(currentUserProvider)?.hasPassword ?? false;
    return UiSectionCard(
      tone: UiSectionTone.danger,
      heading: 'Danger Zone',
      icon: FontAwesomeIcons.triangleExclamation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s4,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s0_5,
            children: [
              UiText(
                'Delete Account',
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.text,
              ),
              UiText(
                'Permanently delete your account and all associated habit tracking, streaks, and progress.',
                size: UiTextSize.xs,
                color: ui.textMuted,
              ),
            ],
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
      ),
    );
  }
}
