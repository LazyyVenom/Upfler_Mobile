import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/notifications/providers/notification_preferences_provider.dart';
import 'package:upfler_mobile/features/you/widgets/you_section.dart';
import 'package:upfler_mobile/features/you/widgets/you_switch.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class NotificationPreferencesSection extends ConsumerWidget {
  const NotificationPreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final prefs = ref.watch(notificationPreferencesProvider).value;
    return YouSection(
      icon: FontAwesomeIcons.bell,
      title: 'Notification Preferences',
      children: [
        Row(
          spacing: 10,
          children: [
            FaIcon(FontAwesomeIcons.heart, size: 12, color: ui.textMuted),
            Expanded(
              child: Text(
                'Social alerts',
                style: uiTextStyle(
                  context,
                  fontSize: 14,
                  lineHeight: 20,
                  color: ui.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            YouSwitch(
              value: prefs?.socialAlerts ?? false,
              onChanged: prefs == null
                  ? null
                  : (value) => ref
                        .read(notificationPreferencesProvider.notifier)
                        .setSocialAlerts(value),
            ),
          ],
        ),
      ],
    );
  }
}
