import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/data/apple_auth.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_scaffold.dart';
import 'package:upfler_mobile/features/auth/widgets/password_sign_in_sheet.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _googleLoading = false;
  bool _appleLoading = false;

  bool get _busy => _googleLoading || _appleLoading;

  Future<void> _continueWithGoogle() async {
    setState(() => _googleLoading = true);
    try {
      await ref.read(sessionProvider.notifier).loginWithGoogle();
    } on GoogleAuthException catch (error) {
      _toast(error.message);
    } on Object catch (error) {
      if (!isCancelled(error)) {
        _toast(apiErrorMessage(error, 'Google sign-in failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _googleLoading = false);
      }
    }
  }

  Future<void> _continueWithApple() async {
    setState(() => _appleLoading = true);
    try {
      await ref.read(sessionProvider.notifier).loginWithApple();
    } on AppleAuthException catch (error) {
      _toast(error.message);
    } on Object catch (error) {
      if (!isCancelled(error)) {
        _toast(apiErrorMessage(error, 'Apple sign-in failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _appleLoading = false);
      }
    }
  }

  void _openPasswordSignIn() {
    var sheetOpen = true;
    final session = ref.read(sessionProvider.notifier);
    Future<void> submit(String identifier, String password) async {
      try {
        await session.loginWithPassword(identifier, password);
      } on Object catch (error) {
        if (!sheetOpen && !isCancelled(error)) {
          _toast(apiErrorMessage(error, 'Sign-in failed'));
        }
        rethrow;
      }
    }

    showUiSheet<bool>(
      context,
      title: 'Sign in with password',
      builder: (context) =>
          PasswordSignInSheet(onSubmit: submit, onOpenLink: _openLink),
    ).whenComplete(() => sheetOpen = false);
  }

  Future<void> _openLink(Uri uri) async {
    bool opened;
    try {
      opened = await ref.read(linkOpenerProvider)(uri);
    } on Object {
      opened = false;
    }
    if (!opened) {
      _toast('Could not open link');
    }
  }

  void _toast(String text) {
    if (mounted) {
      UiToast.of(context).push(text: text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final expired = ref.watch(sessionProvider.select((s) => s.expired));
    return AuthScaffold(
      onGoogle: _busy ? null : _continueWithGoogle,
      googleLoading: _googleLoading,
      showApple: ref.watch(appleSignInAvailableProvider),
      onApple: _busy ? null : _continueWithApple,
      appleLoading: _appleLoading,
      onPassword: _busy ? null : _openPasswordSignIn,
      onOpenLink: _openLink,
      sessionExpired: expired,
      onDismissExpired: ref.read(sessionProvider.notifier).dismissExpired,
    );
  }
}
