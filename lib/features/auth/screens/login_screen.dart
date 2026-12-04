import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_scaffold.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _googleLoading = false;

  Future<void> _continueWithGoogle() async {
    setState(() => _googleLoading = true);
    try {
      await ref.read(sessionProvider.notifier).loginWithGoogle();
    } on GoogleAuthException catch (error) {
      if (mounted) {
        UiToast.of(context).push(text: error.message);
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
    final expired = ref.watch(sessionProvider.select((s) => s.expired));
    return AuthScaffold(
      onGoogle: _googleLoading ? null : _continueWithGoogle,
      googleLoading: _googleLoading,
      sessionExpired: expired,
      onDismissExpired: ref.read(sessionProvider.notifier).dismissExpired,
    );
  }
}
