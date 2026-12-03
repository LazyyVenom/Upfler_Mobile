import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({
    super.key,
    required this.hasPassword,
    required this.onConfirm,
    this.onSignInAgain,
  });

  final bool hasPassword;
  final Future<void> Function(String? password) onConfirm;
  final VoidCallback? onSignInAgain;

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  final _password = TextEditingController();
  bool _busy = false;
  bool _signInAgain = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _password.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    if (_busy) {
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _signInAgain = false;
    });
    final password = widget.hasPassword ? _password.text : null;
    try {
      await widget.onConfirm(password);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _signInAgain = needsSignInAgain(error);
          _error = _signInAgain
              ? signInAgainMessage
              : apiErrorMessage(error, 'Could not delete account');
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        Row(
          spacing: UiSpace.s3,
          children: [
            FaIcon(
              FontAwesomeIcons.triangleExclamation,
              color: ui.danger,
              size: UiIconSize.xl,
            ),
            Expanded(
              child: UiText(
                'This action is permanent and cannot be undone.',
                size: UiTextSize.xs,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
        UiText(
          'Are you sure you want to delete your account? All your habits, streaks, XP achievements, and posted logs will be permanently wiped.',
          size: UiTextSize.sm,
          leading: UiLeading.relaxed,
          color: ui.text,
        ),
        if (widget.hasPassword)
          UiInput(controller: _password, hint: 'Password', obscure: true),
        if (_error != null)
          UiText(_error!, size: UiTextSize.xs, color: ui.danger),
        if (_signInAgain && widget.onSignInAgain != null)
          UiButton(
            label: 'Sign in again',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.sm,
            fullWidth: true,
            onPressed: () {
              Navigator.of(context).pop(false);
              widget.onSignInAgain!();
            },
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: UiSpace.s2,
          children: [
            UiButton(
              label: 'Cancel',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            UiButton(
              label: 'Permanently Delete',
              variant: UiButtonVariant.danger,
              size: UiButtonSize.sm,
              loading: _busy,
              onPressed: widget.hasPassword && _password.text.isEmpty
                  ? null
                  : _confirm,
            ),
          ],
        ),
      ],
    );
  }
}
