import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/notifications/providers/notification_preferences_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class NotificationPreferencesSection extends ConsumerWidget {
  const NotificationPreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final preferences = ref.watch(notificationPreferencesProvider).value;
    final socialAlerts = preferences?.socialAlerts ?? false;
    final controller = ref.read(notificationPreferencesProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Text(
          'Notification Preferences',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textHeading,
            fontWeight: FontWeight.w600,
          ),
        ),
        UiCard(
          size: UiCardSize.lg,
          onTap: preferences == null
              ? null
              : () => controller.setSocialAlerts(!socialAlerts),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ui.surfaceOverlay,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: ui.border),
                ),
                child: FaIcon(
                  FontAwesomeIcons.heart,
                  size: 11,
                  color: ui.textMuted,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Social alerts',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Semantics(
                toggled: socialAlerts,
                label: 'Toggle Social alerts',
                child: Switch(
                  value: socialAlerts,
                  onChanged: preferences == null
                      ? null
                      : (value) => controller.setSocialAlerts(value),
                  activeThumbColor: ui.surface,
                  activeTrackColor: ui.accent,
                  inactiveThumbColor: ui.surface,
                  inactiveTrackColor: ui.surfaceOverlay,
                  trackOutlineColor: WidgetStatePropertyAll(ui.border),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
