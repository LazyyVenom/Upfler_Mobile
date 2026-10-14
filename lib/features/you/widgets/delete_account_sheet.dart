import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({
    super.key,
    required this.hasPassword,
    required this.onConfirm,
  });

  final bool hasPassword;
  final Future<void> Function(String? password) onConfirm;

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  final _password = TextEditingController();
  bool _busy = false;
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
    });
    final password = widget.hasPassword ? _password.text : null;
    try {
      await widget.onConfirm(password);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on Object catch (error) {
      if (mounted) {
        setState(
          () => _error = apiErrorMessage(error, 'Could not delete account'),
        );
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
      spacing: 16,
      children: [
        Row(
          spacing: 12,
          children: [
            FaIcon(
              FontAwesomeIcons.triangleExclamation,
              color: ui.danger,
              size: 22,
            ),
            Expanded(
              child: Text(
                'This action is permanent and cannot be undone.',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.textMuted,
                ),
              ),
            ),
          ],
        ),
        Text(
          'Are you sure you want to delete your account? All your habits, streaks, XP achievements, and posted logs will be permanently wiped.',
          style: uiTextStyle(
            context,
            fontSize: 14,
            lineHeight: 22,
            color: ui.text,
          ),
        ),
        if (widget.hasPassword)
          UiInput(controller: _password, hint: 'Password', obscure: true),
        if (_error != null)
          Text(
            _error!,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: 8,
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
