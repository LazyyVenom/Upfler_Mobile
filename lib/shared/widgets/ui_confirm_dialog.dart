import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_button.dart';
import 'ui_text.dart';

Future<bool> showUiConfirm(
  BuildContext context, {
  required String title,
  String? message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool destructive = false,
  bool busy = false,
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
      busy: busy,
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
    required this.busy,
  });

  final String title;
  final String? message;
  final String confirmLabel;
  final String cancelLabel;
  final bool destructive;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;

    return Dialog(
      backgroundColor: ui.surface,
      surfaceTintColor: ui.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: UiRadius.brXl2,
        side: BorderSide(color: ui.border, width: UiBorder.width),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 384),
        child: Padding(
          padding: const EdgeInsets.all(UiSpace.s6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s4,
            children: [
              UiText(
                title,
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.textHeading,
              ),
              if (message != null)
                UiText(message!, size: UiTextSize.sm, color: ui.textSecondary),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: UiSpace.s2,
                children: [
                  UiButton(
                    label: cancelLabel,
                    variant: UiButtonVariant.outline,
                    size: UiButtonSize.sm,
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                  UiButton(
                    label: confirmLabel,
                    variant: destructive
                        ? UiButtonVariant.danger
                        : UiButtonVariant.primary,
                    size: UiButtonSize.sm,
                    loading: busy,
                    onPressed: () => Navigator.of(context).pop(true),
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
