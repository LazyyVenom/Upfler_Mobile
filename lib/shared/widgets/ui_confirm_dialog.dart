import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';

Future<bool> showUiConfirm(
  BuildContext context, {
  required String title,
  String? message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool destructive = false,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    barrierColor: context.ui.scrim,
    builder: (dialogContext) => _UiConfirmDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      destructive: destructive,
    ),
  );
  return confirmed ?? false;
}

class _UiConfirmDialog extends StatelessWidget {
  const _UiConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.destructive,
  });

  final String title;
  final String? message;
  final String confirmLabel;
  final String cancelLabel;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    const buttonPadding = EdgeInsets.symmetric(horizontal: 14, vertical: 6);
    const buttonTextStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
    );

    return Dialog(
      backgroundColor: ui.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: ui.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 384),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: ui.textHeading,
                ),
              ),
              if (message != null)
                Text(
                  message!,
                  style: TextStyle(fontSize: 14, color: ui.textSecondary),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ui.text,
                      backgroundColor: ui.surface,
                      side: BorderSide(color: ui.border),
                      padding: buttonPadding,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: buttonShape,
                      textStyle: buttonTextStyle,
                    ),
                    child: Text(cancelLabel),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: FilledButton.styleFrom(
                      backgroundColor: destructive ? ui.danger : ui.bold,
                      foregroundColor: destructive
                          ? ui.dangerContrast
                          : ui.textInverse,
                      elevation: 0,
                      padding: buttonPadding,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: buttonShape,
                      textStyle: buttonTextStyle,
                    ),
                    child: Text(confirmLabel),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
