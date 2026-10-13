import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '404',
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.w900,
                  color: ui.text,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Page Not Found',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: ui.text,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "The page you're looking for doesn't exist or has been moved.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: ui.textMuted,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              UiPressable(
                onTap: () => context.go('/home'),
                builder: (context, pressed) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: ui.bold.withValues(alpha: pressed ? 0.9 : 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Return to Home',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ui.textInverse,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
