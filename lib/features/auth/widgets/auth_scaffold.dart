import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';
import 'package:upfler_mobile/shared/widgets/apple_sign_in_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/upfler_logo.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.onGoogle,
    required this.googleLoading,
    required this.onOpenLink,
    this.onPassword,
    this.showApple = false,
    this.onApple,
    this.appleLoading = false,
    this.sessionExpired = false,
    this.onDismissExpired,
  });

  final VoidCallback? onGoogle;
  final bool googleLoading;
  final ValueChanged<Uri> onOpenLink;
  final VoidCallback? onPassword;
  final bool showApple;
  final VoidCallback? onApple;
  final bool appleLoading;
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
                            if (showApple)
                              AppleSignInButton(
                                loading: appleLoading,
                                onPressed: onApple,
                              ),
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
                            if (onPassword != null)
                              Center(
                                child: _TextLink(
                                  label: 'Sign in with password',
                                  size: UiTextSize.sm,
                                  onTap: onPassword!,
                                ),
                              ),
                            _LegalNotice(onOpen: onOpenLink),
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

class _LegalNotice extends StatelessWidget {
  const _LegalNotice({required this.onOpen});

  final ValueChanged<Uri> onOpen;

  @override
  Widget build(BuildContext context) {
    final color = context.ui.textMuted;
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        UiText(
          'By continuing you agree to our ',
          size: UiTextSize.xs,
          color: color,
        ),
        _TextLink(label: 'Terms', onTap: () => onOpen(termsUri)),
        UiText(' and ', size: UiTextSize.xs, color: color),
        _TextLink(label: 'Privacy Policy', onTap: () => onOpen(privacyUri)),
      ],
    );
  }
}

class _TextLink extends StatelessWidget {
  const _TextLink({
    required this.label,
    required this.onTap,
    this.size = UiTextSize.xs,
  });

  final String label;
  final VoidCallback onTap;
  final UiTextSize size;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Semantics(
      link: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Text(
          label,
          style: context.text(
            size,
            weight: UiWeight.semibold,
            color: ui.textSecondary,
            decoration: TextDecoration.underline,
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
