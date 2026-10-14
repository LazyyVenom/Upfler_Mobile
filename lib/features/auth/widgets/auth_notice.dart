import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

class AuthNotice extends StatelessWidget {
  const AuthNotice({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.danger.withValues(alpha: 0.1),
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: UiSpace.s3_5,
          vertical: UiSpace.s2_5,
        ),
        child: Text(
          message,
          style: context.text(UiTextSize.xs, color: ui.danger),
        ),
      ),
    );
  }
}
