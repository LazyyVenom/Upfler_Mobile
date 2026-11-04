import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(UiSpace.s6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: UiSpace.s3,
            children: [
              UiText(
                '404',
                size: UiTextSize.xl7,
                weight: UiWeight.black,
                leading: UiLeading.none,
                tracking: UiTracking.tight,
                color: ui.text,
              ),
              UiText(
                'Page Not Found',
                size: UiTextSize.lg,
                weight: UiWeight.bold,
                color: ui.text,
              ),
              UiText(
                "The page you're looking for doesn't exist or has been moved.",
                align: TextAlign.center,
                size: UiTextSize.sm,
                leading: UiLeading.relaxed,
                color: ui.textMuted,
              ),
              const SizedBox(height: UiSpace.s2),
              UiButton(
                label: 'Return to Home',
                onPressed: () => context.go('/feed'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
