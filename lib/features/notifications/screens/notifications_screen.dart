import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/notifications/models/notification_filter.dart';
import 'package:upfler_mobile/features/notifications/models/notification_response.dart';
import 'package:upfler_mobile/features/notifications/providers/notifications_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';
import 'package:upfler_mobile/features/notifications/utils/notification_text.dart';
import 'package:upfler_mobile/features/notifications/widgets/notification_row.dart';
import 'package:upfler_mobile/features/you/widgets/notification_preferences_section.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/widgets/ui_underline_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(notificationsProvider.notifier).reload());
      }
    });
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) {
      return;
    }
    final position = _scroll.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      unawaited(ref.read(notificationsProvider.notifier).loadMore());
    }
  }

  Future<void> _open(NotificationResponse item) async {
    if (!item.read) {
      await _markRead(item.id, read: true);
    }
    final link = notificationLink(item);
    if (link != null && mounted) {
      unawaited(context.push(link));
    }
  }

  Future<void> _markRead(String id, {required bool read}) async {
    final ok = await ref
        .read(notificationsProvider.notifier)
        .markRead(id, read: read);
    if (!ok && mounted) {
      UiToast.of(context).push(text: 'Could not update notification');
    }
  }

  Future<void> _delete(String id) async {
    final ok = await ref.read(notificationsProvider.notifier).remove(id);
    if (!ok && mounted) {
      UiToast.of(context).push(text: 'Could not delete notification');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(notificationsProvider);
    final unread = ref.watch(unreadCountProvider).value ?? 0;
    final controller = ref.read(notificationsProvider.notifier);
    const filters = NotificationFilter.values;
    final now = ref.watch(clockProvider)();

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: controller.reload,
          child: CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  UiSpace.s4,
                  UiSpace.s4,
                  UiSpace.s4,
                  0,
                ),
                sliver: SliverList.list(
                  children: [
                    UiPageHeader(
                      title: 'Notifications',
                      badge: unread > 0
                          ? UiBadge(
                              label: '$unread new',
                              variant: UiBadgeVariant.accentSubtle,
                              size: UiBadgeSize.sm,
                              pill: true,
                            )
                          : null,
                      actions: [
                        if (unread > 0)
                          UiButton(
                            label: 'Mark all read',
                            size: UiButtonSize.xs,
                            variant: UiButtonVariant.outline,
                            leftIcon: FaIcon(
                              FontAwesomeIcons.checkDouble,
                              size: UiIconSize.xs,
                              color: ui.accent,
                            ),
                            onPressed: controller.markAllRead,
                          ),
                      ],
                    ),
                    const SizedBox(height: UiSpace.s3_5),
                    UiUnderlineTabs<NotificationFilter>(
                      size: UiUnderlineTabsSize.sm,
                      tabs: [
                        for (final filter in filters)
                          UiUnderlineTab(
                            value: filter,
                            label: _filterLabel(filter),
                          ),
                      ],
                      activeValue: state.filter,
                      onChanged: controller.setFilter,
                    ),
                    const SizedBox(height: UiSpace.s3),
                  ],
                ),
              ),
              if (state.error != null && state.items.isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
                  sliver: SliverToBoxAdapter(
                    child: UiEmptyState(
                      message: state.error!,
                      actionLabel: 'Retry',
                      onAction: controller.reload,
                    ),
                  ),
                )
              else if (state.items.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
                  sliver: SliverList.separated(
                    itemCount: state.items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: UiSpace.s1_5),
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return NotificationRow(
                        key: ValueKey(item.id),
                        item: item,
                        now: now,
                        onOpen: () => unawaited(_open(item)),
                        onToggleRead: () =>
                            unawaited(_markRead(item.id, read: !item.read)),
                        onDelete: () => unawaited(_delete(item.id)),
                      );
                    },
                  ),
                )
              else if (state.loading)
                const SliverToBoxAdapter(
                  child: UiSkeletonList(rows: 6, rowHeight: 72),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
                  sliver: SliverToBoxAdapter(
                    child: UiEmptyState(
                      message: 'No notifications',
                      icon: FontAwesomeIcons.bell,
                      messageColor: ui.textHeading,
                    ),
                  ),
                ),
              if (state.loading && state.items.isNotEmpty)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: UiSpace.s4,
                      vertical: UiSpace.s2,
                    ),
                    child: UiSkeleton(height: 72, radius: UiRadius.lg),
                  ),
                ),
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  UiSpace.s4,
                  UiSpace.s6,
                  UiSpace.s4,
                  UiSpace.s6,
                ),
                sliver: SliverToBoxAdapter(
                  child: NotificationPreferencesSection(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _filterLabel(NotificationFilter filter) {
  return switch (filter) {
    NotificationFilter.all => 'All',
    NotificationFilter.unread => 'Unread',
    NotificationFilter.social => 'Social',
    NotificationFilter.progress => 'Progress',
    NotificationFilter.system => 'System',
  };
}
