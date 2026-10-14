import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/widgets/delete_account_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class DangerZoneSection extends ConsumerWidget {
  const DangerZoneSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final hasPassword = ref.watch(currentUserProvider)?.hasPassword ?? false;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.danger.withValues(alpha: 0.05),
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(UiSpace.s5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: UiSpace.s4,
          children: [
            Row(
              spacing: UiSpace.s2,
              children: [
                FaIcon(
                  FontAwesomeIcons.triangleExclamation,
                  color: ui.danger,
                  size: UiIconSize.lg,
                ),
                Expanded(
                  child: UiText(
                    'Danger Zone',
                    size: UiTextSize.base,
                    weight: UiWeight.semibold,
                    color: ui.danger,
                  ),
                ),
              ],
            ),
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
      ),
    );
  }
}
