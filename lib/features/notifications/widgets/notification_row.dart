import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/models/notification_type.dart';
import 'package:upfler_mobile/features/notifications/utils/notification_text.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class NotificationRow extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final ui = context.ui;
    final textColor = item.read ? ui.textSecondary : ui.text;
    return UiCard(
      variant: item.read ? UiCardVariant.completed : UiCardVariant.standard,
      size: UiCardSize.lg,
      onTap: onOpen,
      child: Row(
        children: [
          _Leading(item: item),
          const SizedBox(width: 10),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    notificationText(item),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: textColor,
                      fontWeight: item.read ? FontWeight.w500 : FontWeight.w600,
                    ),
                  ),
                ),
                if (!item.read) ...[
                  const SizedBox(width: 6),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: ui.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
                const SizedBox(width: 6),
                Text(
                  relativeTime(item.createdAt, now),
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                  ),
                ),
              ],
            ),
          ),
          _RowAction(
            label: item.read ? 'Mark as unread' : 'Mark as read',
            icon: item.read
                ? FontAwesomeIcons.envelope
                : FontAwesomeIcons.envelopeOpen,
            onTap: onToggleRead,
          ),
          _RowAction(
            label: 'Delete notification',
            icon: FontAwesomeIcons.trash,
            onTap: onDelete,
          ),
        ],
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
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ui.surfaceOverlay,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ui.border),
        ),
        child: FaIcon(typeIcon, size: 11, color: ui.textMuted),
      );
    }
    return SizedBox.square(
      dimension: 32,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          UserAvatar(
            username: actor.username,
            name: actor.name,
            src: actor.avatarUrl,
            size: AvatarSize.sm,
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 14,
              height: 14,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: ui.surface,
                shape: BoxShape.circle,
                border: Border.all(color: ui.border),
              ),
              child: FaIcon(typeIcon, size: 7, color: ui.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

class _RowAction extends StatelessWidget {
  const _RowAction({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final FaIconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) => Padding(
          padding: const EdgeInsets.all(6),
          child: FaIcon(icon, size: 10, color: context.ui.textMuted),
        ),
      ),
    );
  }
}

FaIconData _typeIcon(NotificationType type) {
  return switch (type) {
    NotificationType.follow => FontAwesomeIcons.userPlus,
    NotificationType.reaction => FontAwesomeIcons.heart,
    NotificationType.levelUp => FontAwesomeIcons.trophy,
    NotificationType.system => FontAwesomeIcons.bell,
  };
}
