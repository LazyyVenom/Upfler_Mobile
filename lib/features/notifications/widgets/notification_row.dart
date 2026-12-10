import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';
import 'package:upfler_mobile/features/notifications/utils/notification_text.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/relative_time.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class NotificationRow extends ConsumerWidget {
  const NotificationRow({
    super.key,
    required this.item,
    required this.now,
    required this.onOpen,
    required this.onToggleRead,
    required this.onDelete,
  });

  final NotificationResponse item;
  final DateTime now;
  final VoidCallback onOpen;
  final VoidCallback onToggleRead;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final textColor = item.read ? ui.textSecondary : ui.text;
    return UiPressable(
      onTap: onOpen,
      builder: (context, pressed) => Container(
        color: pressed
            ? ui.hover
            : item.read
            ? null
            : ui.accent.withValues(alpha: 0.06),
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s3,
          UiSpace.s2,
          UiSpace.s3,
        ),
        child: Row(
          children: [
            _Leading(item: item),
            const SizedBox(width: UiSpace.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: UiSpace.s0_5,
                children: [
                  UiText(
                    notificationText(item),
                    size: UiTextSize.sm,
                    weight: item.read ? UiWeight.normal : UiWeight.semibold,
                    color: textColor,
                    maxLines: 2,
                  ),
                  UiText(
                    formatRelativeTime(
                      item.createdAt,
                      now: now,
                      timeZone: timeZone,
                      style: RelativeTimeStyle.notification,
                    ),
                    size: UiTextSize.xs,
                    color: ui.textMuted,
                  ),
                ],
              ),
            ),
            if (!item.read)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: UiSpace.s1_5),
                child: Container(
                  width: UiSpace.s2,
                  height: UiSpace.s2,
                  decoration: BoxDecoration(
                    color: ui.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            UiIconButton(
              icon: FaIcon(
                item.read
                    ? FontAwesomeIcons.envelope
                    : FontAwesomeIcons.envelopeOpen,
                size: UiIconSize.sm,
              ),
              semanticLabel: item.read ? 'Mark as unread' : 'Mark as read',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.sm,
              onPressed: onToggleRead,
            ),
            UiIconButton(
              icon: const FaIcon(FontAwesomeIcons.trash, size: UiIconSize.sm),
              semanticLabel: 'Delete notification',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.sm,
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _Leading extends StatelessWidget {
  const _Leading({required this.item});

  final NotificationResponse item;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final typeIcon = _typeIcon(item.type);
    final actor = item.actor;
    if (actor == null) {
      return Container(
        width: AvatarSize.md,
        height: AvatarSize.md,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ui.accent.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: FaIcon(typeIcon, size: UiIconSize.md, color: ui.accent),
      );
    }
    return SizedBox.square(
      dimension: AvatarSize.md,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          UserAvatar(
            username: actor.username,
            name: actor.name,
            src: actor.avatarUrl,
            size: AvatarSize.md,
            onTap: () =>
                context.push(tabPath(context, 'users/${actor.username}')),
          ),
          Positioned(
            right: -UiSpace.s0_5,
            bottom: -UiSpace.s0_5,
            child: Container(
              width: UiSpace.s4,
              height: UiSpace.s4,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: ui.surface,
                shape: BoxShape.circle,
                border: Border.all(color: ui.border),
              ),
              child: FaIcon(typeIcon, size: UiIconSize.xs, color: ui.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

FaIconData _typeIcon(NotificationType type) {
  return switch (type) {
    NotificationType.follow => FontAwesomeIcons.userPlus,
    NotificationType.reaction => FontAwesomeIcons.heart,
    NotificationType.comment => FontAwesomeIcons.comment,
    NotificationType.mention => FontAwesomeIcons.at,
    NotificationType.levelUp => FontAwesomeIcons.trophy,
    NotificationType.system => FontAwesomeIcons.bell,
  };
}
