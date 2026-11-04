import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_settings_group.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UiPage(
      appBar: const UiAppBar(title: 'Settings'),
      body: ListView(
        padding: const EdgeInsets.all(UiSpace.s4),
        children: [
          UiSettingsGroup(
            label: 'Your stuff',
            items: [
              UiSettingsItem(
                icon: FontAwesomeIcons.gem,
                title: 'Treasures',
                onTap: () => context.push('/you/settings/treasures'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.paw,
                title: 'Pets',
                onTap: () => context.push('/you/settings/pets'),
              ),
              UiSettingsItem(
                icon: FontAwesomeIcons.bookmark,
                title: 'Saved',
                onTap: () => context.push('/you/settings/saved'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
