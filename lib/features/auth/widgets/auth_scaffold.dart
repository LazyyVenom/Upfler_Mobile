import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.isLogin,
    required this.onGoogle,
    required this.googleLoading,
    required this.inputs,
    required this.footerPrompt,
    required this.footerLinkLabel,
    required this.onFooterLink,
  });

  final bool isLogin;
  final VoidCallback? onGoogle;
  final bool googleLoading;
  final Widget inputs;
  final String footerPrompt;
  final String footerLinkLabel;
  final VoidCallback onFooterLink;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s4,
            vertical: UiSpace.s8,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 448),
              child: Column(
                spacing: UiSpace.s4,
                children: [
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
                        _Heading(isLogin: isLogin),
                        UiButton(
                          label: isLogin
                              ? 'Log In with Google'
                              : 'Sign Up with Google',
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
                        const _OrDivider(),
                        inputs,
                        _FooterLink(
                          prompt: footerPrompt,
                          linkLabel: footerLinkLabel,
                          onTap: onFooterLink,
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
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.isLogin});

  final bool isLogin;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: UiSpace.s2,
      children: [
        UiText(
          isLogin ? 'Welcome back' : 'Create your account',
          size: UiTextSize.xl2,
          weight: UiWeight.bold,
          tracking: UiTracking.tight,
          color: context.ui.textHeading,
          align: TextAlign.center,
        ),
        UiText(
          isLogin
              ? 'Enter your credentials to continue your progress'
              : 'Join the community and start building daily habits',
          size: UiTextSize.sm,
          color: context.ui.textSecondary,
          align: TextAlign.center,
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: UiSpace.s3,
      children: [
        const Expanded(child: UiDivider()),
        UiText(
          'OR',
          size: UiTextSize.xs,
          weight: UiWeight.semibold,
          tracking: UiTracking.wider,
          color: context.ui.textFaded,
        ),
        const Expanded(child: UiDivider()),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({
    required this.prompt,
    required this.linkLabel,
    required this.onTap,
  });

  final String prompt;
  final String linkLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Padding(
      padding: const EdgeInsets.only(top: UiSpace.s2),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          UiText(prompt, size: UiTextSize.sm, color: ui.textSecondary),
          UiPressable(
            onTap: onTap,
            builder: (context, pressed) => Text(
              linkLabel,
              style: context
                  .text(
                    UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: pressed ? ui.textSecondary : ui.text,
                  )
                  .copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: ui.borderBold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
