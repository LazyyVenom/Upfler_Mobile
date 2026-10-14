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
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
              fallback: '/u/${widget.username}',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: UiTabs(
                tabs: const [
                  UiTab(label: 'Followers'),
                  UiTab(label: 'Following'),
                ],
                selectedIndex: mode.index,
                variant: UiTabsVariant.underline,
                onChanged: (index) => context.go(
                  '/u/${widget.username}/${FollowListMode.values[index].name}',
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: list.when(
                loading: () => const _Notice(text: 'Loading...'),
                error: (error, _) => _Notice(
                  text: apiErrorMessage(error, 'Failed to load users'),
                  onRetry: () => ref.invalidate(followListProvider(_key)),
                ),
                data: (state) {
                  if (state.items.isEmpty) {
                    return const _Notice(text: 'No users');
                  }
                  return RefreshIndicator(
                    color: ui.accent,
                    onRefresh: _refresh,
                    child: ListView.separated(
                      controller: _scroll,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      itemCount:
                          state.items.length + (state.loadingMore ? 1 : 0),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        if (index >= state.items.length) {
                          return Center(
                            child: SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: ui.accent,
                              ),
                            ),
                          );
                        }
                        final item = state.items[index];
                        return FollowListRow(
                          item: item,
                          isSelf: item.username == self,
                          onOpen: () => context.push('/u/${item.username}'),
                          onToggleFollow: () => runSocialAction(
                            context,
                            () => ref
                                .read(followListProvider(_key).notifier)
                                .toggleFollow(item.username),
                            failure: 'Could not update follow',
                          ),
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

class _Notice extends StatelessWidget {
  const _Notice({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
          if (onRetry != null)
            UiButton(
              label: 'Retry',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.xs,
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}
