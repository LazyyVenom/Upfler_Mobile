import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/you/widgets/notification_preferences_section.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UiPage(
      appBar: const UiAppBar(title: 'Notifications'),
      body: ListView(
        padding: const EdgeInsets.all(UiSpace.s4),
        children: const [NotificationPreferencesSection()],
      ),
    );
  }
}
