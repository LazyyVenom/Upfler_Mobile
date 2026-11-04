import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_mode.dart';
import 'package:upfler_mobile/features/profile/providers/follow_list_provider.dart';
import 'package:upfler_mobile/features/profile/widgets/follow_list_row.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_detail_top_bar.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class FollowListScreen extends ConsumerStatefulWidget {
  const FollowListScreen({
    super.key,
    required this.username,
    required this.mode,
  });

  final String username;
  final FollowListMode mode;

  @override
  ConsumerState<FollowListScreen> createState() => _FollowListScreenState();
}

class _FollowListScreenState extends ConsumerState<FollowListScreen> {
  final _scroll = ScrollController();

  FollowListKey get _key => (username: widget.username, mode: widget.mode);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients || _scroll.position.extentAfter >= 400) return;
    unawaited(_loadMore());
  }

  Future<void> _loadMore() {
    return runSocialAction(
      context,
      () => ref.read(followListProvider(_key).notifier).loadMore(),
      failure: 'Failed to load users',
    );
  }

  Future<void> _refresh() {
    return runSocialAction(context, () async {
      ref.invalidate(followListProvider(_key));
      await ref.read(followListProvider(_key).future);
    }, failure: 'Failed to load users');
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final self = ref.watch(currentUsernameProvider);
    final list = ref.watch(followListProvider(_key));
    final mode = widget.mode;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: Column(
          children: [
            ProfileDetailTopBar(
              title: '@${widget.username}',
              fallback: tabPath(context, 'users/${widget.username}'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
              child: UiTabs(
                tabs: const [
                  UiTab(label: 'Followers'),
                  UiTab(label: 'Following'),
                ],
                selectedIndex: mode.index,
                variant: UiTabsVariant.underline,
                onChanged: (index) => context.pushReplacement(
                  tabPath(
                    context,
                    'users/${widget.username}/${FollowListMode.values[index].name}',
                  ),
                ),
              ),
            ),
            const SizedBox(height: UiSpace.s3),
            Expanded(
              child: list.when(
                loading: () => const UiSkeletonList(rows: 6, rowHeight: 56),
                error: (error, _) => UiEmptyState(
                  message: apiErrorMessage(error, 'Failed to load users'),
                  variant: UiEmptyStateVariant.compact,
                  actionLabel: 'Retry',
                  onAction: () => ref.invalidate(followListProvider(_key)),
                ),
                data: (state) {
                  if (state.items.isEmpty) {
                    return const UiEmptyState(
                      message: 'No users',
                      variant: UiEmptyStateVariant.compact,
                    );
                  }
                  return RefreshIndicator(
                    color: ui.accent,
                    onRefresh: _refresh,
                    child: ListView.separated(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      controller: _scroll,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(
                        UiSpace.s4,
                        0,
                        UiSpace.s4,
                        UiSpace.s6,
                      ),
                      itemCount:
                          state.items.length + (state.loadingMore ? 1 : 0),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: UiSpace.s2),
                      itemBuilder: (context, index) {
                        if (index >= state.items.length) {
                          return const UiSkeleton(
                            height: 56,
                            radius: UiRadius.lg,
                          );
                        }
                        final item = state.items[index];
                        return FollowListRow(
                          item: item,
                          isSelf: item.username == self,
                          onOpen: () => context.push(
                            tabPath(context, 'users/${item.username}'),
                          ),
                          onToggleFollow: () => ref
                              .read(followListProvider(_key).notifier)
                              .toggleFollow(item.username),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
