import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/providers/username_availability_provider.dart';
import 'package:upfler_mobile/features/auth/validation/auth_validation.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/you/models/profile_draft.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/utils/account_validation.dart';
import 'package:upfler_mobile/features/you/utils/social_links.dart';
import 'package:upfler_mobile/features/you/widgets/interests_section.dart';
import 'package:upfler_mobile/features/you/widgets/profile_details_section.dart';
import 'package:upfler_mobile/features/you/widgets/social_profiles_section.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class ProfileDetailsScreen extends ConsumerWidget {
  const ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) {
      return const UiPage(
        appBar: UiAppBar(title: 'Profile details'),
        body: Padding(
          padding: EdgeInsets.all(UiSpace.s4),
          child: UiSkeleton(height: 240),
        ),
      );
    }
    return _ProfileDetailsContent(key: ValueKey(user.email), user: user);
  }
}

class _ProfileDetailsContent extends ConsumerStatefulWidget {
  const _ProfileDetailsContent({super.key, required this.user});

  final UserMe user;

  @override
  ConsumerState<_ProfileDetailsContent> createState() =>
      _ProfileDetailsContentState();
}

class _ProfileDetailsContentState
    extends ConsumerState<_ProfileDetailsContent> {
  late final TextEditingController _firstName;
  late final TextEditingController _lastName;
  late final TextEditingController _username;
  late final TextEditingController _bio;
  late final TextEditingController _github;
  late final TextEditingController _twitter;
  late final TextEditingController _linkedin;
  late final TextEditingController _website;
  late String _country;
  late List<String> _savedValues;
  bool _saving = false;
  bool _saved = false;
  Timer? _savedTimer;

  @override
  void initState() {
    super.initState();
    final user = widget.user;
    _firstName = TextEditingController(text: user.firstName);
    _lastName = TextEditingController(text: user.lastName ?? '');
    _username = TextEditingController(text: user.username ?? '');
    _bio = TextEditingController(text: user.bio ?? '');
    _country = user.countryCode ?? '';
    String socialUrl(String platform) {
      return user.socialProfiles
              .where((profile) => profile.platform == platform)
              .map((profile) => profile.url)
              .firstOrNull ??
          '';
    }

    _github = TextEditingController(
      text: urlToHandle(socialUrl('GITHUB'), githubBase),
    );
    _twitter = TextEditingController(
      text: urlToHandle(socialUrl('TWITTER'), twitterBase),
    );
    _linkedin = TextEditingController(text: socialUrl('LINKEDIN'));
    _website = TextEditingController(text: socialUrl('WEBSITE'));
    _savedValues = _values;
  }

  List<TextEditingController> get _controllers => [
    _firstName,
    _lastName,
    _username,
    _bio,
    _github,
    _twitter,
    _linkedin,
    _website,
  ];

  List<String> get _values => [
    for (final controller in _controllers) controller.text.trim(),
    _country,
  ];

  bool get _dirty => !listEquals(_values, _savedValues);

  Future<void> _confirmLeave() async {
    final discard = await showUiConfirm(
      context,
      title: 'Discard unsaved changes?',
      confirmLabel: 'Discard',
    );
    if (!discard || !mounted) return;
    setState(() => _savedValues = _values);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).maybePop();
    });
  }

  @override
  void dispose() {
    _savedTimer?.cancel();
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _toast(String text) {
    if (mounted) {
      UiToast.of(context).push(text: text);
    }
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    final user = widget.user;
    final social = buildSocialItems((
      github: _github.text,
      twitter: _twitter.text,
      linkedin: _linkedin.text,
      website: _website.text,
    ));
    if (social.error != null) {
      _toast(social.error!);
      return;
    }
    final problem =
        validateFirstName(_firstName.text) ??
        validateLastName(_lastName.text) ??
        (_usernameChanged(user) ? validateUsername(_username.text) : null);
    if (problem != null) {
      _toast(problem);
      return;
    }
    if (_usernameChanged(user) && _usernameAvailable(user) == false) {
      _toast('Username is taken');
      return;
    }
    final submitted = _values;
    setState(() => _saving = true);
    try {
      await ref
          .read(youActionsProvider)
          .saveProfile(
            current: user,
            draft: ProfileDraft(
              firstName: _firstName.text,
              lastName: _lastName.text,
              username: _username.text,
              bio: _bio.text,
              countryCode: _country.isEmpty ? null : _country,
              timezone: user.timezone,
            ),
            social: social.items,
          );
      if (mounted) {
        setState(() {
          _saved = true;
          _savedValues = submitted;
        });
        _savedTimer?.cancel();
        _savedTimer = Timer(const Duration(seconds: 3), () {
          if (mounted) {
            setState(() => _saved = false);
          }
        });
      }
    } on Object catch (error) {
      _toast(apiErrorMessage(error, 'Could not save changes'));
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  bool _usernameChanged(UserMe user) {
    return _username.text.trim().toLowerCase() !=
        (user.username ?? '').toLowerCase();
  }

  bool? _usernameAvailable(UserMe user, {bool watch = false}) {
    if (!_usernameChanged(user) || validateUsername(_username.text) != null) {
      return null;
    }
    final query = usernameAvailabilityProvider(
      _username.text.trim().toLowerCase(),
    );
    return watch ? ref.watch(query).value : ref.read(query).value;
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    final changed = _usernameChanged(user);
    final usernameError = changed ? validateUsername(_username.text) : null;
    final available = _usernameAvailable(user, watch: true);
    final ui = context.ui;
    return ListenableBuilder(
      listenable: Listenable.merge(_controllers),
      builder: (context, child) => PopScope(
        canPop: !_dirty,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _confirmLeave();
        },
        child: child!,
      ),
      child: UiPage(
        appBar: UiAppBar(
          title: 'Profile details',
          actions: [
            ListenableBuilder(
              listenable: Listenable.merge(_controllers),
              builder: (context, _) => UiButton(
                label: _saved && !_dirty ? 'Saved' : 'Save',
                size: UiButtonSize.sm,
                loading: _saving,
                leftIcon: _saved && !_dirty
                    ? FaIcon(
                        FontAwesomeIcons.check,
                        size: UiIconSize.sm,
                        color: ui.success,
                      )
                    : null,
                onPressed: _dirty ? _save : null,
              ),
            ),
            const SizedBox(width: UiSpace.s4),
          ],
        ),
        onRefresh: () => ref.read(sessionProvider.notifier).refreshUser(),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(
            UiSpace.s4,
            UiSpace.s4,
            UiSpace.s4,
            UiSpace.s8,
          ),
          children: [
            ProfileDetailsSection(
              firstNameController: _firstName,
              lastNameController: _lastName,
              usernameController: _username,
              bioController: _bio,
              countryCode: _country,
              onCountryChanged: (value) => setState(() => _country = value),
              usernameChanged: changed,
              usernameError: usernameError,
              usernameAvailable: available,
              onUsernameChanged: () => setState(() {}),
            ),
            const SizedBox(height: UiSpace.s4),
            const InterestsSection(),
            const SizedBox(height: UiSpace.s4),
            SocialProfilesSection(
              githubController: _github,
              twitterController: _twitter,
              linkedinController: _linkedin,
              websiteController: _website,
            ),
          ],
        ),
      ),
    );
  }
}
