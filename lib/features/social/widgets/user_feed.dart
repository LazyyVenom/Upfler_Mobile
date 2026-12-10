import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_tabs.dart';

class UserFeed extends ConsumerStatefulWidget {
  const UserFeed({super.key});

  @override
  ConsumerState<UserFeed> createState() => _UserFeedState();
}

class _UserFeedState extends ConsumerState<UserFeed> {
  final _scroll = ScrollController();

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
    if (_scroll.hasClients && _scroll.position.extentAfter < 400) {
      ref.read(socialFeedProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final notifier = ref.read(socialFeedProvider.notifier);

    return RefreshIndicator(
      color: ui.accent,
      onRefresh: () => notifier.fetchFeed(),
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: const [UserFeedSlivers()],
      ),
    );
  }
}

class UserFeedSlivers extends ConsumerStatefulWidget {
  const UserFeedSlivers({super.key, this.drag});

  final ValueListenable<double>? drag;

  @override
  ConsumerState<UserFeedSlivers> createState() => _UserFeedSliversState();
}

class _UserFeedSliversState extends ConsumerState<UserFeedSlivers> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(socialFeedProvider.notifier).fetchFeed();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      socialFeedProvider.select(
        (s) => (
          posts: s.posts,
          total: s.total,
          loading: s.loading,
          error: s.error,
          filter: s.filter,
        ),
      ),
    );
    final notifier = ref.read(socialFeedProvider.notifier);
    final posts = state.posts;
    final hasMore = posts.length < state.total;

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: UiTabs(
            variant: UiTabsVariant.underline,
            tabs: const [
              UiTab(label: 'All'),
              UiTab(label: 'Interests'),
              UiTab(label: 'Following'),
              UiTab(label: 'My Logs'),
            ],
            selectedIndex: FeedFilter.values.indexOf(state.filter),
            drag: widget.drag,
            onChanged: (index) => notifier.setFilter(FeedFilter.values[index]),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: UiSpace.s4)),
        if (state.loading && posts.isEmpty)
          const SliverToBoxAdapter(
            child: UiSwipeSlide(
              child: Column(
                children: [
                  UiSkeletonPost(),
                  UiSkeletonPost(),
                  UiSkeletonPost(),
                ],
              ),
            ),
          )
        else if (state.error != null && posts.isEmpty)
          SliverToBoxAdapter(
            child: UiSwipeSlide(
              child: UiFailureInline(
                error: state.error,
                onRetry: () => notifier.fetchFeed(),
              ),
            ),
          )
        else if (posts.isNotEmpty)
          SliverList.separated(
            itemCount: posts.length + (hasMore && state.loading ? 1 : 0),
            separatorBuilder: (_, _) => const SizedBox(height: UiSpace.s4),
            itemBuilder: (context, index) {
              if (index >= posts.length) {
                return const UiSkeletonPost();
              }
              final post = posts[index];
              return UiSwipeSlide(
                key: ValueKey(post.id),
                child: FeedPostCard(post: post),
              );
            },
          )
        else
          SliverToBoxAdapter(
            child: UiSwipeSlide(child: _EmptyFeed(filter: state.filter)),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: UiSpace.s6)),
      ],
    );
  }
}

class _EmptyFeed extends StatelessWidget {
  const _EmptyFeed({required this.filter});

  final FeedFilter filter;

  @override
  Widget build(BuildContext context) {
    final title = switch (filter) {
      FeedFilter.myLogs => 'Share your first win',
      FeedFilter.interests => 'No posts in your interests yet',
      _ => 'Your feed is quiet',
    };
    final subtitle = filter == FeedFilter.myLogs
        ? 'Post a habit streak, a lesson or a small win.'
        : 'Follow people or share an update to get things going.';
    return UiEmptyState(
      message: title,
      description: subtitle,
      icon: FontAwesomeIcons.compass,
      actionLabel: 'New post',
      actionIcon: FontAwesomeIcons.plus,
      onAction: () => showCreatePostSheet(context),
      variant: UiEmptyStateVariant.hero,
    );
  }
}
