import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 448),
              child: Column(
                spacing: 16,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: ui.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: ui.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 20,
                      children: [
                        _Heading(isLogin: isLogin),
                        UiButton(
                          label: isLogin
                              ? 'Log In with Google'
                              : 'Sign Up with Google',
                          variant: UiButtonVariant.outline,
                          size: UiButtonSize.lg,
                          fullWidth: true,
                          leftIcon: const FaIcon(FontAwesomeIcons.google),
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
                  Text(
                    '© ${DateTime.now().year} UpFler. Distraction-free habit growth.',
                    textAlign: TextAlign.center,
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.textFaded,
                    ),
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
    final ui = context.ui;
    return Column(
      spacing: 8,
      children: [
        Text(
          isLogin ? 'Welcome back' : 'Create your account',
          textAlign: TextAlign.center,
          style: uiTextStyle(
            context,
            fontSize: 24,
            lineHeight: 32,
            color: ui.textHeading,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          isLogin
              ? 'Enter your credentials to continue your progress'
              : 'Join the community and start building daily habits',
          textAlign: TextAlign.center,
          style: uiTextStyle(
            context,
            fontSize: 14,
            lineHeight: 20,
            color: ui.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      spacing: 12,
      children: [
        Expanded(child: Container(height: 1, color: ui.active)),
        Text(
          'OR',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textFaded,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        Expanded(child: Container(height: 1, color: ui.active)),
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
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            prompt,
            style: uiTextStyle(
              context,
              fontSize: 14,
              lineHeight: 20,
              color: ui.textSecondary,
            ),
          ),
          UiPressable(
            onTap: onTap,
            builder: (context, pressed) => Text(
              linkLabel,
              style:
                  uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: pressed ? ui.textSecondary : ui.text,
                    fontWeight: FontWeight.w600,
                  ).copyWith(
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
