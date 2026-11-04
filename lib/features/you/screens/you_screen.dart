import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/auth/providers/username_availability_provider.dart';
import 'package:upfler_mobile/features/you/utils/timezone_options.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/you/models/profile_draft.dart';
import 'package:upfler_mobile/features/you/providers/profile_appearance_provider.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/auth/validation/auth_validation.dart';
import 'package:upfler_mobile/features/you/utils/account_validation.dart';
import 'package:upfler_mobile/features/you/utils/social_links.dart';
import 'package:upfler_mobile/features/you/widgets/appearance_section.dart';
import 'package:upfler_mobile/features/you/widgets/danger_zone_section.dart';
import 'package:upfler_mobile/features/you/widgets/interests_section.dart';
import 'package:upfler_mobile/features/you/widgets/notification_preferences_section.dart';
import 'package:upfler_mobile/features/you/widgets/password_section.dart';
import 'package:upfler_mobile/features/you/widgets/profile_details_section.dart';
import 'package:upfler_mobile/features/you/widgets/social_profiles_section.dart';
import 'package:upfler_mobile/features/you/widgets/you_profile_header.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_settings_group.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(profileAppearanceSyncProvider);
    final user = ref.watch(currentUserProvider);
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: user == null
            ? const _YouLoading()
            : _YouContent(key: ValueKey(user.email), user: user),
      ),
    );
  }
}

class _YouLoading extends StatelessWidget {
  const _YouLoading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(UiSpace.s4),
      child: Column(
        children: [
          UiSkeleton(height: 80),
          SizedBox(height: UiSpace.s4),
          UiSkeleton(height: 240),
        ],
      ),
    );
  }
}

class _YouContent extends ConsumerStatefulWidget {
  const _YouContent({super.key, required this.user});

  final UserMe user;

  @override
  ConsumerState<_YouContent> createState() => _YouContentState();
}

class _YouContentState extends ConsumerState<_YouContent> {
  late final TextEditingController _firstName;
  late final TextEditingController _lastName;
  late final TextEditingController _username;
  late final TextEditingController _bio;
  late final TextEditingController _github;
  late final TextEditingController _twitter;
  late final TextEditingController _linkedin;
  late final TextEditingController _website;
  late String _country;
  late String _timezone;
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
    _timezone = user.timezone.isEmpty
        ? fallbackDeviceTimezoneId()
        : user.timezone;
    if (user.timezone.isEmpty) {
      _resolveDeviceTimezone();
    }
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
  }

  Future<void> _resolveDeviceTimezone() async {
    final initial = _timezone;
    final id = await deviceTimezoneId();
    if (mounted && _timezone == initial && id != initial) {
      setState(() => _timezone = id);
    }
  }

  @override
  void dispose() {
    _savedTimer?.cancel();
    for (final controller in [
      _firstName,
      _lastName,
      _username,
      _bio,
      _github,
      _twitter,
      _linkedin,
      _website,
    ]) {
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
              timezone: _timezone,
            ),
            social: social.items,
          );
      if (mounted) {
        setState(() => _saved = true);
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
    final ui = context.ui;
    final user = widget.user;
    final changed = _usernameChanged(user);
    final usernameError = changed ? validateUsername(_username.text) : null;
    final available = _usernameAvailable(user, watch: true);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
          child: UiPageHeader(
            title: 'You',
            actions: [
              UiIconAction(
                icon: FontAwesomeIcons.gear,
                semanticLabel: 'Settings',
                onTap: () => context.push('/you/settings'),
              ),
              UiButton(
                label: _saved ? 'Saved' : 'Save Changes',
                size: UiButtonSize.sm,
                loading: _saving,
                leftIcon: _saved
                    ? FaIcon(
                        FontAwesomeIcons.check,
                        size: UiIconSize.sm,
                        color: ui.success,
                      )
                    : null,
                onPressed: _save,
              ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            color: ui.accent,
            onRefresh: () => ref.read(sessionProvider.notifier).refreshUser(),
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(
                UiSpace.s4,
                UiSpace.s4,
                UiSpace.s4,
                UiSpace.s8,
              ),
              children: [
                YouProfileHeader(user: user),
                const SizedBox(height: UiSpace.s4),
                UiSettingsGroup(
                  items: [
                    UiSettingsItem(
                      icon: FontAwesomeIcons.chartLine,
                      title: 'Progress',
                      onTap: () => context.push('/you/progress'),
                    ),
                    UiSettingsItem(
                      icon: FontAwesomeIcons.lightbulb,
                      title: 'Learnings',
                      onTap: () => context.push('/you/learnings'),
                    ),
                  ],
                ),
                const SizedBox(height: UiSpace.s4),
                ProfileDetailsSection(
                  firstNameController: _firstName,
                  lastNameController: _lastName,
                  usernameController: _username,
                  bioController: _bio,
                  countryCode: _country,
                  onCountryChanged: (value) => setState(() => _country = value),
                  timezone: _timezone,
                  onTimezoneChanged: (value) =>
                      setState(() => _timezone = value),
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
                const SizedBox(height: UiSpace.s4),
                const AppearanceSection(),
                const SizedBox(height: UiSpace.s4),
                const NotificationPreferencesSection(),
                const SizedBox(height: UiSpace.s4),
                const PasswordSection(),
                const SizedBox(height: UiSpace.s4),
                UiButton(
                  label: 'Log out',
                  variant: UiButtonVariant.outline,
                  fullWidth: true,
                  leftIcon: const FaIcon(
                    FontAwesomeIcons.arrowRightFromBracket,
                    size: UiIconSize.sm,
                  ),
                  onPressed: () => ref.read(youActionsProvider).logout(),
                ),
                const SizedBox(height: UiSpace.s4),
                const DangerZoneSection(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
