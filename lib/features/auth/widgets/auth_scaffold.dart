import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/upfler_logo.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.onGoogle,
    required this.googleLoading,
    this.sessionExpired = false,
    this.onDismissExpired,
  });

  final VoidCallback? onGoogle;
  final bool googleLoading;
  final bool sessionExpired;
  final VoidCallback? onDismissExpired;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, viewport) => SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s4,
              vertical: UiSpace.s8,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (viewport.maxHeight - UiSpace.s8 * 2).clamp(
                  0,
                  double.infinity,
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 448),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: UiSpace.s4,
                    children: [
                      if (sessionExpired)
                        UiFailureNotice(
                          kind: FailureKind.sessionExpired,
                          onDismiss: onDismissExpired,
                        ),
                      Container(
                        padding: const EdgeInsets.all(UiSpace.s6),
                        decoration: BoxDecoration(
                          color: ui.surface,
                          borderRadius: UiRadius.brXl2,
                          border: Border.all(color: ui.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: UiSpace.s5,
                          children: [
                            const _Heading(),
                            UiButton(
                              label: 'Continue with Google',
                              variant: UiButtonVariant.outline,
                              size: UiButtonSize.md,
                              fullWidth: true,
                              leftIcon: const FaIcon(
                                FontAwesomeIcons.google,
                                size: UiIconSize.lg,
                              ),
                              loading: googleLoading,
                              onPressed: onGoogle,
                            ),
                            const UiButton(
                              label: 'Continue with Apple',
                              variant: UiButtonVariant.outline,
                              size: UiButtonSize.md,
                              fullWidth: true,
                              leftIcon: FaIcon(
                                FontAwesomeIcons.apple,
                                size: UiIconSize.lg,
                              ),
                            ),
                          ],
                        ),
                      ),
                      UiText(
                        '© ${DateTime.now().year} UpFler. Distraction-free habit growth.',
                        size: UiTextSize.xs,
                        color: ui.textFaded,
                        align: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: UiSpace.s2,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: UiSpace.s2),
          child: UpflerLogo(),
        ),
        UiText(
          'Welcome to Upfler',
          size: UiTextSize.xl2,
          weight: UiWeight.bold,
          tracking: UiTracking.tight,
          color: context.ui.textHeading,
          align: TextAlign.center,
        ),
        UiText(
          'Join the community and start building daily habits',
          size: UiTextSize.sm,
          color: context.ui.textSecondary,
          align: TextAlign.center,
        ),
      ],
    );
  }
}
