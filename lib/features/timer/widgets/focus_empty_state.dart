import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class FocusEmptyState extends StatelessWidget {
  const FocusEmptyState({
    super.key,
    required this.message,
    this.detail,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? detail;
  final FaIconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (icon != null) FaIcon(icon, size: 13, color: ui.textMuted),
          Text(
            message,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (detail != null)
            Text(
              detail!,
              textAlign: TextAlign.center,
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          if (actionLabel != null && onAction != null)
            UiButton(
              label: actionLabel,
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
