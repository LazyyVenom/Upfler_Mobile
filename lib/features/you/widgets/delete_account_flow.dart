import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/widgets/delete_account_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

Future<void> startDeleteAccount(BuildContext context, WidgetRef ref) async {
  final actions = ref.read(youActionsProvider);
  final hasPassword = ref.read(currentUserProvider)?.hasPassword ?? false;
  final deleted = await showUiSheet<bool>(
    context,
    title: 'Delete UpFler Account?',
    builder: (_) => DeleteAccountSheet(
      hasPassword: hasPassword,
      onConfirm: (password) => actions.deleteAccount(password: password),
      onSignInAgain: actions.logout,
    ),
  );
  if (deleted == true) {
    await actions.logout(track: false);
  }
}
