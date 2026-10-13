import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/auth/data/google_id_token.dart';
import 'package:upfler_mobile/features/auth/models/register_request.dart';
import 'package:upfler_mobile/features/auth/providers/username_availability_provider.dart';
import 'package:upfler_mobile/features/auth/validation/auth_validation.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_notice.dart';
import 'package:upfler_mobile/features/auth/widgets/auth_scaffold.dart';
import 'package:upfler_mobile/features/auth/widgets/signup_step_indicator.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key, this.from, this.initialUsername});

  final String? from;
  final String? initialUsername;

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _touched = <SignupField>{};
  int _step = 1;
  bool _step1Attempted = false;
  bool _step2Attempted = false;
  String? _apiError;
  bool _loading = false;
  bool _googleLoading = false;

  @override
  void initState() {
    super.initState();
    _username.text = widget.initialUsername ?? '';
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _username.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  TextEditingController _controllerFor(SignupField field) {
    return switch (field) {
      SignupField.firstName => _firstName,
      SignupField.lastName => _lastName,
      SignupField.username => _username,
      SignupField.email => _email,
      SignupField.password => _password,
      SignupField.confirmPassword => _confirmPassword,
    };
  }

  String get _normalizedUsername => _username.text.trim().toLowerCase();

  bool get _usernameValid => validateUsername(_normalizedUsername) == null;

  UsernameAvailability _availability({required bool watch}) {
    if (_step != 2 || !_usernameValid) {
      return UsernameAvailability.idle;
    }
    final value = watch
        ? ref.watch(usernameAvailabilityProvider(_normalizedUsername))
        : ref.read(usernameAvailabilityProvider(_normalizedUsername));
    return usernameAvailabilityFrom(value);
  }

  String? _errorFor(SignupField field, UsernameAvailability availability) {
    if (field == SignupField.username &&
        availability == UsernameAvailability.taken) {
      return 'Username is taken';
    }
    final attempted = _step == 1 ? _step1Attempted : _step2Attempted;
    if (!_touched.contains(field) && !attempted) {
      return null;
    }
    return validateSignupField(
      field,
      _controllerFor(field).text,
      password: _password.text,
    );
  }

  bool _hasStep1Error() {
    return const [
      SignupField.email,
      SignupField.password,
      SignupField.confirmPassword,
    ].any(
      (field) =>
          validateSignupField(
            field,
            _controllerFor(field).text,
            password: _password.text,
          ) !=
          null,
    );
  }

  bool _hasStep2Error() {
    return const [
      SignupField.username,
      SignupField.firstName,
      SignupField.lastName,
    ].any(
      (field) =>
          validateSignupField(
            field,
            _controllerFor(field).text,
            password: _password.text,
          ) !=
          null,
    );
  }

  void _continue() {
    setState(() => _step1Attempted = true);
    if (_hasStep1Error()) {
      return;
    }
    setState(() => _step = 2);
  }

  Future<void> _register() async {
    setState(() => _step2Attempted = true);
    if (_hasStep2Error() ||
        _availability(watch: false) == UsernameAvailability.taken) {
      return;
    }
    setState(() {
      _apiError = null;
      _loading = true;
    });
    try {
      await ref
          .read(sessionProvider.notifier)
          .register(
            RegisterRequest(
              firstName: _firstName.text.trim(),
              lastName: _lastName.text.trim(),
              username: _normalizedUsername,
              email: _email.text.trim(),
              password: _password.text,
            ),
          );
    } on Object catch (error) {
      if (mounted && !isCancelled(error)) {
        _showApiError(apiErrorMessage(error, 'Registration failed'));
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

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

  void _submit() {
    if (_step == 1) {
      _continue();
    } else {
      _register();
    }
  }

  void _touch(SignupField field) {
    if (!_touched.contains(field)) {
      setState(() => _touched.add(field));
    }
  }

  @override
  Widget build(BuildContext context) {
    final availability = _availability(watch: true);
    return AuthScaffold(
      isLogin: false,
      onGoogle: _googleLoading || _loading ? null : _signUpWithGoogle,
      googleLoading: _googleLoading,
      footerPrompt: 'Already have an account? ',
      footerLinkLabel: 'Log in',
      onFooterLink: () => context.go(authSwitchPath(loginPath, widget.from)),
      inputs: _step == 1 ? _buildStepOne() : _buildStepTwo(availability),
    );
  }

  Widget _buildStepOne() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        SignupStepIndicator(step: _step),
        if (_apiError != null) AuthNotice(message: _apiError!),
        _field(
          SignupField.email,
          label: 'Email Address',
          hint: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          availability: UsernameAvailability.idle,
        ),
        _field(
          SignupField.password,
          label: 'Password',
          hint: 'At least 8 characters',
          obscure: true,
          availability: UsernameAvailability.idle,
        ),
        _field(
          SignupField.confirmPassword,
          label: 'Confirm Password',
          hint: 'Confirm your password',
          obscure: true,
          availability: UsernameAvailability.idle,
          onSubmitted: _continue,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: UiButton(
            label: 'Continue',
            fullWidth: true,
            rightIcon: const FaIcon(FontAwesomeIcons.arrowRight),
            onPressed: _continue,
          ),
        ),
      ],
    );
  }

  Widget _buildStepTwo(UsernameAvailability availability) {
    final usernameError = _errorFor(SignupField.username, availability);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        SignupStepIndicator(step: _step),
        if (_apiError != null) AuthNotice(message: _apiError!),
        _field(
          SignupField.username,
          label: 'Username',
          hint: 'Choose your handle',
          availability: availability,
        ),
        if (usernameError == null &&
            availability == UsernameAvailability.available)
          Text(
            'Available',
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: context.ui.success,
            ),
          ),
        _field(
          SignupField.firstName,
          label: 'First Name',
          hint: 'John',
          availability: UsernameAvailability.idle,
        ),
        _field(
          SignupField.lastName,
          label: 'Last Name',
          hint: 'Doe',
          availability: UsernameAvailability.idle,
          onSubmitted: _register,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            spacing: 12,
            children: [
              UiButton(
                label: 'Back',
                variant: UiButtonVariant.outline,
                leftIcon: const FaIcon(FontAwesomeIcons.arrowLeft),
                onPressed: _loading ? null : () => setState(() => _step = 1),
              ),
              Expanded(
                child: UiButton(
                  label: 'Complete Registration',
                  loadingLabel: 'Creating Account...',
                  fullWidth: true,
                  loading: _loading,
                  onPressed: _loading ? null : _submit,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _field(
    SignupField field, {
    required String label,
    required String hint,
    required UsernameAvailability availability,
    bool obscure = false,
    TextInputType? keyboardType,
    VoidCallback? onSubmitted,
  }) {
    final error = _errorFor(field, availability);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (hasFocus) {
        if (!hasFocus) {
          _touch(field);
        }
      },
      child: UiInput(
        label: label,
        hint: hint,
        controller: _controllerFor(field),
        obscure: obscure,
        keyboardType: keyboardType,
        errorText: error,
        textInputAction: onSubmitted == null
            ? TextInputAction.next
            : TextInputAction.done,
        onChanged: (_) => setState(() {}),
        onSubmitted: onSubmitted == null ? null : (_) => onSubmitted(),
      ),
    );
  }
}
