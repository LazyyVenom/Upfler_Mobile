import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/auth/data/google_id_token.dart';
import 'package:upfler_mobile/features/auth/validation/auth_validation.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_notice.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_scaffold.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.from});

  final String? from;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  String? _fieldError;
  String? _apiError;
  bool _loading = false;
  bool _googleLoading = false;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final invalid =
        validateLoginIdentifier(_identifier.text) ??
        validateLoginPassword(_password.text);
    setState(() {
      _fieldError = invalid;
      _apiError = null;
    });
    if (invalid != null) {
      return;
    }
    setState(() => _loading = true);
    try {
      await ref
          .read(sessionProvider.notifier)
          .login(_identifier.text, _password.text);
    } on Object catch (error) {
      if (mounted && !isCancelled(error)) {
        _showApiError(apiErrorMessage(error, 'Login failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _signInWithGoogle() async {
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
        _showApiError(apiErrorMessage(error, 'Google sign-in failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _googleLoading = false);
      }
    }
  }

  void _showApiError(String message) {
    setState(() => _apiError = message);
    UiToast.of(context).push(text: message);
  }

  @override
  Widget build(BuildContext context) {
    final notice = _fieldError ?? _apiError;
    return AuthScaffold(
      isLogin: true,
      onGoogle: _googleLoading || _loading ? null : _signInWithGoogle,
      googleLoading: _googleLoading,
      footerPrompt: "Don't have an account? ",
      footerLinkLabel: 'Sign up',
      onFooterLink: () => context.go(authSwitchPath(signupPath, widget.from)),
      inputs: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          if (notice != null) AuthNotice(message: notice),
          UiInput(
            label: 'Username or Email',
            hint: 'Enter your username or email',
            controller: _identifier,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          UiInput(
            label: 'Password',
            hint: 'Enter your password',
            controller: _password,
            obscure: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
          ),
          UiButton(
            label: 'Log In',
            fullWidth: true,
            loading: _loading,
            onPressed: _loading || _googleLoading ? null : _submit,
          ),
        ],
      ),
    );
  }
}
