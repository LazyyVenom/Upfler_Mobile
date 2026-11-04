import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/auth/data/google_id_token.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_scaffold.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key, this.from});

  final String? from;

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  bool _googleLoading = false;

  Future<void> _signUpWithGoogle() async {
    if (Env.googleServerClientId.isEmpty) {
      UiToast.of(context).push(text: 'Google sign-in is not configured');
      return;
    }
    setState(() => _googleLoading = true);
    try {
      final idToken = await requestGoogleIdToken();
      if (idToken != null) {
        await ref.read(sessionProvider.notifier).loginWithGoogle(idToken);
      }
    } on Object catch (error) {
      if (mounted && !isCancelled(error)) {
        UiToast.of(context)
            .push(text: apiErrorMessage(error, 'Google sign-in failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _googleLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      isLogin: false,
      onGoogle: _googleLoading ? null : _signUpWithGoogle,
      googleLoading: _googleLoading,
      footerPrompt: 'Already have an account? ',
      footerLinkLabel: 'Log in',
      onFooterLink: () => context.go(authSwitchPath(loginPath, widget.from)),
    );
  }
}
