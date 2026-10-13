import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'UpFler',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: ui.textHeading,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: ui.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
