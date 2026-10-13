import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class AuthNotice extends StatelessWidget {
  const AuthNotice({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.danger.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Text(
          message,
          style: uiTextStyle(
            context,
            fontSize: 13,
            lineHeight: 18,
            color: ui.danger,
          ),
        ),
      ),
    );
  }
}
