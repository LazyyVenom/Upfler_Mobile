import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/account_enums.dart';
import 'package:upfler_mobile/features/profile/models/social_profile_item.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/you/models/profile_draft.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/utils/timezone_options.dart';
import 'package:upfler_mobile/features/you/widgets/searchable_picker_field.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TimezoneScreen extends ConsumerStatefulWidget {
  const TimezoneScreen({super.key});

  @override
  ConsumerState<TimezoneScreen> createState() => _TimezoneScreenState();
}

class _TimezoneScreenState extends ConsumerState<TimezoneScreen> {
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(currentUserProvider);
    if (user != null && user.timezone.isEmpty) {
      _applyDeviceTimezone(user);
    }
  }

  Future<void> _applyDeviceTimezone(UserMe user) async {
    final id = await deviceTimezoneId();
    if (mounted && id.isNotEmpty) {
      await _save(user, id);
    }
  }

  Future<void> _save(UserMe user, String timezone) async {
    if (_saving || timezone == user.timezone) {
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(youActionsProvider)
          .saveProfile(
            current: user,
            draft: ProfileDraft(
              firstName: user.firstName,
              lastName: user.lastName ?? '',
              username: user.username ?? '',
              bio: user.bio ?? '',
              countryCode: user.countryCode,
              timezone: timezone,
            ),
            social: [
              for (final profile in user.socialProfiles)
                if (_platform(profile.platform) case final platform?)
                  SocialProfileItem(platform: platform, url: profile.url),
            ],
          );
    } on Object catch (error) {
      if (mounted) {
        UiToast.of(context)
            .push(text: apiErrorMessage(error, 'Could not save time zone'));
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  SocialPlatform? _platform(String value) {
    for (final platform in SocialPlatform.values) {
      if (platform.name.toUpperCase() == value.toUpperCase()) {
        return platform;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final current = user?.timezone ?? '';
    return UiPage(
      appBar: const UiAppBar(title: 'Timezone'),
      body: ListView(
        padding: const EdgeInsets.all(UiSpace.s4),
        children: [
          UiSectionCard(
            icon: FontAwesomeIcons.globe,
            heading: 'Time zone',
            child: IgnorePointer(
              ignoring: user == null || _saving,
              child: SearchablePickerField(
                label: 'Your time zone',
                options: [
                  for (final zone in timezoneOptionsFor(current))
                    PickerOption(value: zone.id, label: zone.label),
                ],
                value: current,
                onChanged: (value) {
                  if (user != null) {
                    _save(user, value);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
