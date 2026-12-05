import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_button.dart';

class AppleSignInButton extends StatelessWidget {
  const AppleSignInButton({
    super.key,
    required this.onPressed,
    this.loading = false,
  });

  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return UiButton(
      label: 'Continue with Apple',
      size: UiButtonSize.md,
      fullWidth: true,
      backgroundColor: dark ? Colors.white : Colors.black,
      foregroundColor: dark ? Colors.black : Colors.white,
      leftIcon: const FaIcon(FontAwesomeIcons.apple, size: UiIconSize.lg),
      loading: loading,
      onPressed: onPressed,
    );
  }
}
