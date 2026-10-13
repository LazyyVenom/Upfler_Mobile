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
import 'package:upfler_mobile/features/notifications/widgets/notification_preferences_section.dart';
import 'package:upfler_mobile/features/notifications/widgets/notification_row.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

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
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: controller.reload,
          child: CustomScrollView(
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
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
                              size: 10,
                              color: ui.accent,
                            ),
                            onPressed: controller.markAllRead,
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    UiTabs(
                      variant: UiTabsVariant.underline,
                      compact: true,
                      tabs: [
                        for (final filter in filters)
                          UiTab(label: _filterLabel(filter)),
                      ],
                      selectedIndex: filters.indexOf(state.filter),
                      onChanged: (index) =>
                          controller.setFilter(filters[index]),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
              if (state.error != null && state.items.isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverToBoxAdapter(
                    child: UiCard(
                      size: UiCardSize.lg,
                      child: Column(
                        spacing: 8,
                        children: [
                          Text(
                            state.error!,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12, color: ui.textMuted),
                          ),
                          UiButton(
                            label: 'Retry',
                            size: UiButtonSize.xs,
                            variant: UiButtonVariant.outline,
                            onPressed: controller.reload,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else if (state.items.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList.separated(
                    itemCount: state.items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 6),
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
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverToBoxAdapter(
                    child: UiCard(
                      size: UiCardSize.lg,
                      child: Column(
                        spacing: 8,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: ui.surfaceOverlay,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: ui.border),
                            ),
                            child: FaIcon(
                              FontAwesomeIcons.bell,
                              size: 14,
                              color: ui.textMuted,
                            ),
                          ),
                          Text(
                            state.loading ? 'Loading' : 'No notifications',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: ui.textHeading,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (state.loading && state.items.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: ui.accent,
                        ),
                      ),
                    ),
                  ),
                ),
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 24),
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
