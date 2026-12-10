import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/utils/timezone_options.dart';
import 'package:upfler_mobile/features/you/widgets/delete_account_flow.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_settings_group.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (ref.read(petsProvider).pets.isEmpty) {
        ref.read(petsProvider.notifier).fetchPets();
      }
    });
  }

  Future<void> _logout() async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Log out?',
      message: 'You will need to sign in again to use Upfler.',
      confirmLabel: 'Log out',
      destructive: true,
    );
    if (confirmed && mounted) {
      await ref.read(youActionsProvider).logout();
    }
  }

  Future<void> _open(Uri uri) async {
    bool opened;
    try {
      opened = await ref.read(linkOpenerProvider)(uri);
    } on Object {
      opened = false;
    }
    if (!opened && mounted) {
      UiToast.of(context).push(text: 'Could not open link');
    }
  }

  @override
  Widget build(BuildContext context) {
    final petName = ref.watch(
      petsProvider.select((state) => state.primary?.nickname),
    );
    final timezone = ref.watch(
      currentUserProvider.select((user) => user?.timezone ?? ''),
    );
    return UiPage(
      appBar: const UiAppBar(title: 'Settings'),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: UiSpace.s4),
        children: [
          UiSettingsGroup(
            label: 'Your stuff',
            items: [
              UiSettingsItem(
                icon: FontAwesomeIcons.paw,
                title: 'Pets',
                trailing: petName,
                onTap: () => context.push('/you/settings/pets'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.bookmark,
                title: 'Saved',
                onTap: () => context.push('/you/settings/saved'),
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s6),
          UiSettingsGroup(
            label: 'Privacy',
            items: [
              UiSettingsItem(
                icon: FontAwesomeIcons.ban,
                title: 'Blocked users',
                onTap: () => context.push('/you/settings/blocked'),
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s6),
          UiSettingsGroup(
            label: 'Account',
            items: [
              UiSettingsItem(
                icon: FontAwesomeIcons.user,
                title: 'Profile details',
                onTap: () => context.push('/you/settings/profile'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.globe,
                title: 'Timezone',
                trailing: timezoneShortLabel(timezone),
                onTap: () => context.push('/you/settings/timezone'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.palette,
                title: 'Theme & accent',
                onTap: () => context.push('/you/settings/appearance'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.bell,
                title: 'Notifications',
                onTap: () => context.push('/you/settings/notifications'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.arrowRightFromBracket,
                title: 'Log out',
                destructive: true,
                onTap: _logout,
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.trash,
                title: 'Delete account',
                destructive: true,
                onTap: () => startDeleteAccount(context, ref),
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s6),
          UiSettingsGroup(
            label: 'About',
            items: [
              UiSettingsItem(
                icon: FontAwesomeIcons.circleQuestion,
                title: 'Support',
                onTap: () => _open(supportUri),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.shieldHalved,
                title: 'Privacy Policy',
                onTap: () => _open(privacyUri),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.fileLines,
                title: 'Terms of Service',
                onTap: () => _open(termsUri),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
