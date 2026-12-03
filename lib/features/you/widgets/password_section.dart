import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/utils/account_validation.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PasswordSection extends ConsumerStatefulWidget {
  const PasswordSection({super.key});

  @override
  ConsumerState<PasswordSection> createState() => _PasswordSectionState();
}

class _PasswordSectionState extends ConsumerState<PasswordSection> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  bool _done = false;
  bool _signInAgain = false;
  String? _error;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit(bool hasPassword) async {
    if (_busy) {
      return;
    }
    setState(() {
      _error = null;
      _done = false;
      _signInAgain = false;
    });
    final next = _next.text;
    final problem =
        validateNewPassword(next) ??
        (next == _confirm.text ? null : 'Passwords do not match');
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(youActionsProvider)
          .changePassword(
            hasPassword: hasPassword,
            currentPassword: _current.text,
            newPassword: next,
          );
      if (!mounted) {
        return;
      }
      _current.clear();
      _next.clear();
      _confirm.clear();
      setState(() => _done = true);
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _signInAgain = needsSignInAgain(error);
          _error = _signInAgain
              ? signInAgainMessage
              : apiErrorMessage(error, 'Could not update password');
        });
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final hasPassword = ref.watch(currentUserProvider)?.hasPassword ?? false;
    return UiSectionCard(
      icon: FontAwesomeIcons.shieldHalved,
      heading: 'Password',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s4,
        children: [
          if (hasPassword)
            UiInput(
              controller: _current,
              label: 'Current password',
              obscure: true,
            ),
          UiInput(controller: _next, label: 'New password', obscure: true),
          UiInput(
            controller: _confirm,
            label: 'Confirm new password',
            obscure: true,
          ),
          if (_error != null)
            UiText(_error!, size: UiTextSize.xs, color: ui.danger),
          if (_signInAgain)
            UiButton(
              label: 'Sign in again',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              fullWidth: true,
              onPressed: () => ref.read(youActionsProvider).logout(),
            ),
          UiButton(
            label: _done ? 'Updated' : 'Update Password',
            size: UiButtonSize.sm,
            fullWidth: true,
            loading: _busy,
            leftIcon: _done
                ? FaIcon(
                    FontAwesomeIcons.shieldHalved,
                    size: UiIconSize.sm,
                    color: ui.success,
                  )
                : null,
            onPressed: () => _submit(hasPassword),
          ),
        ],
      ),
    );
  }
}
