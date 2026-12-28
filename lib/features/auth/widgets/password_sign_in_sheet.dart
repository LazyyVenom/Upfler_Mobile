import 'package:flutter/material.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_consent.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PasswordSignInSheet extends StatefulWidget {
  const PasswordSignInSheet({
    super.key,
    required this.onSubmit,
    required this.onOpenLink,
  });

  final Future<void> Function(String identifier, String password) onSubmit;
  final ValueChanged<Uri> onOpenLink;

  @override
  State<PasswordSignInSheet> createState() => _PasswordSignInSheetState();
}

class _PasswordSignInSheetState extends State<PasswordSignInSheet> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();
  bool _busy = false;
  String? _error;

  bool get _ready =>
      _identifier.text.trim().isNotEmpty && _password.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _identifier.addListener(_changed);
    _password.addListener(_changed);
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_ready) {
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onSubmit(_identifier.text.trim(), _password.text);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on Object catch (error) {
      if (mounted && !isCancelled(error)) {
        setState(() => _error = apiErrorMessage(error, 'Sign-in failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        UiInput(
          controller: _identifier,
          hint: 'Email or username',
          autofocus: true,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          enabled: !_busy,
          onSubmitted: (_) => _passwordFocus.requestFocus(),
        ),
        UiInput(
          controller: _password,
          focusNode: _passwordFocus,
          hint: 'Password',
          obscure: true,
          textInputAction: TextInputAction.done,
          enabled: !_busy,
          onSubmitted: (_) => _submit(),
        ),
        if (_error != null)
          UiText(_error!, size: UiTextSize.xs, color: context.ui.danger),
        UiButton(
          label: 'Sign in',
          fullWidth: true,
          loading: _busy,
          onPressed: _ready ? _submit : null,
        ),
        AuthConsent(onOpen: widget.onOpenLink),
      ],
    );
  }
}
