import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_spinner.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
            UiText(
              'UpFler',
              size: UiTextSize.xl3,
              weight: UiWeight.extrabold,
              color: ui.textHeading,
            ),
            const SizedBox(height: UiSpace.s4),
            UiSpinner(size: UiSpinnerSize.md, color: ui.accent),
          ],
        ),
      ),
    );
  }
}
