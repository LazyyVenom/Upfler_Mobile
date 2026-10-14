import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/notifications/providers/notification_preferences_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_switch.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class NotificationPreferencesSection extends ConsumerWidget {
  const NotificationPreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final prefs = ref.watch(notificationPreferencesProvider).value;
    return UiSectionCard(
      icon: FontAwesomeIcons.bell,
      heading: 'Notification Preferences',
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          FaIcon(
            FontAwesomeIcons.heart,
            size: UiIconSize.sm,
            color: ui.textMuted,
          ),
          Expanded(
            child: UiText(
              'Social alerts',
              size: UiTextSize.sm,
              weight: UiWeight.semibold,
              color: ui.text,
            ),
          ),
          UiSwitch(
            value: prefs?.socialAlerts ?? false,
            semanticLabel: 'Social alerts',
            onChanged: prefs == null
                ? null
                : (value) => ref
                      .read(notificationPreferencesProvider.notifier)
                      .setSocialAlerts(value),
          ),
        ],
      ),
    );
  }
}
