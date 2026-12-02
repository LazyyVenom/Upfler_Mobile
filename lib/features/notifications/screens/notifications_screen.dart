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
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_underline_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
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
  final _drag = ValueNotifier<double>(0);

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
    _drag.dispose();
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

    return UiPage(
      appBar: UiAppBar(
        title: 'Notifications',
        actions: [
          if (unread > 0)
            UiButton(
              label: 'Mark all read',
              size: UiButtonSize.xs,
              variant: UiButtonVariant.ghost,
              leftIcon: FaIcon(
                FontAwesomeIcons.checkDouble,
                size: UiIconSize.xs,
                color: ui.accent,
              ),
              onPressed: controller.markAllRead,
            ),
          UiIconAction(
            icon: FontAwesomeIcons.gear,
            semanticLabel: 'Notification settings',
            onTap: () =>
                context.push(tabPath(context, 'notifications/settings')),
          ),
        ],
      ),
      onRefresh: controller.reload,
      body: UiSwipeTabs(
        index: filters.indexOf(state.filter),
        count: filters.length,
        drag: _drag,
        onChanged: (index) => controller.setFilter(filters[index]),
        child: CustomScrollView(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                UiSpace.s4,
                UiSpace.s1,
                UiSpace.s4,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: UiUnderlineTabs<NotificationFilter>(
                  fill: true,
                  drag: _drag,
                  activeValue: state.filter,
                  onChanged: controller.setFilter,
                  tabs: [
                    for (final filter in filters)
                      UiUnderlineTab(
                        value: filter,
                        label: _filterLabel(filter),
                        count: filter == NotificationFilter.unread && unread > 0
                            ? unread
                            : null,
                      ),
                  ],
                ),
              ),
            ),
            if (state.error != null && state.items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: UiSwipeSlide(
                  child: Center(
                    child: UiEmptyState(
                      message: 'Could not load notifications',
                      description: state.error,
                      icon: FontAwesomeIcons.triangleExclamation,
                      iconColor: ui.danger,
                      actionLabel: 'Retry',
                      onAction: controller.reload,
                    ),
                  ),
                ),
              )
            else if (state.items.isNotEmpty)
              SliverList.separated(
                itemCount: state.items.length,
                separatorBuilder: (context, index) => const Padding(
                  padding: EdgeInsets.only(left: UiSpace.s16),
                  child: UiDivider(),
                ),
                itemBuilder: (context, index) {
                  final item = state.items[index];
                  return UiSwipeSlide(
                    key: ValueKey(item.id),
                    child: NotificationRow(
                      item: item,
                      now: now,
                      onOpen: () => unawaited(_open(item)),
                      onToggleRead: () =>
                          unawaited(_markRead(item.id, read: !item.read)),
                      onDelete: () => unawaited(_delete(item.id)),
                    ),
                  );
                },
              )
            else if (state.loading)
              const SliverPadding(
                padding: EdgeInsets.only(top: UiSpace.s3),
                sliver: SliverToBoxAdapter(
                  child: UiSwipeSlide(
                    child: UiSkeletonList(rows: 6, rowHeight: 64),
                  ),
                ),
              )
            else
              SliverFillRemaining(
                hasScrollBody: false,
                child: UiSwipeSlide(
                  child: Center(
                    child: UiEmptyState(
                      message: _emptyTitle(state.filter),
                      description: _emptyDescription(state.filter),
                      icon: _emptyIcon(state.filter),
                    ),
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
                  child: UiSkeleton(height: 64, radius: UiRadius.lg),
                ),
              ),
            if (state.items.isNotEmpty)
              const SliverToBoxAdapter(child: SizedBox(height: UiSpace.s6)),
          ],
        ),
      ),
    );
  }
}

String _emptyTitle(NotificationFilter filter) {
  return switch (filter) {
    NotificationFilter.unread => 'You\'re all caught up',
    _ => 'No notifications yet',
  };
}

String _emptyDescription(NotificationFilter filter) {
  return switch (filter) {
    NotificationFilter.all =>
      'Follows, reactions and level-ups will show up here.',
    NotificationFilter.unread => 'New activity will show up here.',
    NotificationFilter.social =>
      'When people follow you or react to your posts, you\'ll see it here.',
    NotificationFilter.progress =>
      'Level-ups and milestones will show up here.',
    NotificationFilter.system => 'Updates from Upfler will show up here.',
  };
}

FaIconData _emptyIcon(NotificationFilter filter) {
  return switch (filter) {
    NotificationFilter.unread => FontAwesomeIcons.checkDouble,
    NotificationFilter.social => FontAwesomeIcons.userGroup,
    NotificationFilter.progress => FontAwesomeIcons.trophy,
    _ => FontAwesomeIcons.bell,
  };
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
