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
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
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
    return UiCard(
      variant: item.read ? UiCardVariant.completed : UiCardVariant.standard,
      size: UiCardSize.lg,
      onTap: onOpen,
      child: Row(
        children: [
          _Leading(item: item),
          const SizedBox(width: UiSpace.s2_5),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: UiText(
                    notificationText(item),
                    size: UiTextSize.xs,
                    weight: item.read ? UiWeight.medium : UiWeight.semibold,
                    color: textColor,
                    maxLines: 1,
                  ),
                ),
                if (!item.read) ...[
                  const SizedBox(width: UiSpace.s1_5),
                  Container(
                    width: UiSpace.s1_5,
                    height: UiSpace.s1_5,
                    decoration: BoxDecoration(
                      color: ui.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
                const SizedBox(width: UiSpace.s1_5),
                UiText(
                  formatRelativeTime(
                    item.createdAt,
                    now: now,
                    timeZone: timeZone,
                    style: RelativeTimeStyle.notification,
                  ),
                  size: UiTextSize.s11,
                  color: ui.textMuted,
                ),
              ],
            ),
          ),
          UiIconButton(
            icon: FaIcon(
              item.read
                  ? FontAwesomeIcons.envelope
                  : FontAwesomeIcons.envelopeOpen,
              size: UiIconSize.xs,
            ),
            semanticLabel: item.read ? 'Mark as unread' : 'Mark as read',
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            onPressed: onToggleRead,
          ),
          UiIconButton(
            icon: const FaIcon(FontAwesomeIcons.trash, size: UiIconSize.xs),
            semanticLabel: 'Delete notification',
            variant: UiButtonVariant.ghost,
            size: UiButtonSize.xs,
            onPressed: onDelete,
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
        width: UiSpace.s8,
        height: UiSpace.s8,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ui.surfaceOverlay,
          borderRadius: UiRadius.brLg,
          border: Border.all(color: ui.border),
        ),
        child: FaIcon(typeIcon, size: UiIconSize.xs, color: ui.textMuted),
      );
    }
    return SizedBox.square(
      dimension: UiSpace.s8,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          UserAvatar(
            username: actor.username,
            name: actor.name,
            src: actor.avatarUrl,
            size: AvatarSize.sm,
            onTap: () =>
                context.push(tabPath(context, 'users/${actor.username}')),
          ),
          Positioned(
            right: -UiSpace.s0_5,
            bottom: -UiSpace.s0_5,
            child: Container(
              width: UiSpace.s3_5,
              height: UiSpace.s3_5,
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
    NotificationType.levelUp => FontAwesomeIcons.trophy,
    NotificationType.system => FontAwesomeIcons.bell,
  };
}
