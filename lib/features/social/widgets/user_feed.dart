import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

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
  const UserFeedSlivers({
    super.key,
    this.interstitial,
    this.interstitialAfter = 3,
  });

  final Widget? interstitial;
  final int interstitialAfter;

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
    final state = ref.watch(socialFeedProvider);
    final notifier = ref.read(socialFeedProvider.notifier);
    final posts = state.posts;
    final hasMore = posts.length < state.total;
    final interstitial = widget.interstitial;
    final insertAt = interstitial == null
        ? -1
        : (posts.length < widget.interstitialAfter
              ? posts.length
              : widget.interstitialAfter);
    final extra = interstitial == null ? 0 : 1;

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
            onChanged: (index) => notifier.setFilter(FeedFilter.values[index]),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: UiSpace.s4)),
        if (state.loading && posts.isEmpty)
          const SliverToBoxAdapter(
            child: Column(
              children: [UiSkeletonPost(), UiSkeletonPost(), UiSkeletonPost()],
            ),
          )
        else if (state.error != null && posts.isEmpty)
          SliverToBoxAdapter(
            child: UiEmptyState(
              message: state.error!,
              actionLabel: 'Retry',
              onAction: () => notifier.fetchFeed(),
            ),
          )
        else if (posts.isNotEmpty)
          SliverList.separated(
            itemCount:
                posts.length + extra + (hasMore && state.loading ? 1 : 0),
            separatorBuilder: (_, _) => const SizedBox(height: UiSpace.s4),
            itemBuilder: (context, index) {
              if (extra == 1 && index == insertAt) {
                return interstitial!;
              }
              final postIndex = extra == 1 && index > insertAt
                  ? index - 1
                  : index;
              if (postIndex >= posts.length) {
                return const UiSkeletonPost();
              }
              final post = posts[postIndex];
              return FeedPostCard(key: ValueKey(post.id), post: post);
            },
          )
        else ...[
          SliverToBoxAdapter(child: _EmptyFeed(filter: state.filter)),
          if (interstitial != null) ...[
            const SliverToBoxAdapter(child: SizedBox(height: UiSpace.s4)),
            SliverToBoxAdapter(child: interstitial),
          ],
        ],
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
      FeedFilter.myLogs => "You haven't posted any updates yet",
      FeedFilter.interests => 'No posts in your interests yet',
      _ => 'No feed activity here yet',
    };
    final subtitle = filter == FeedFilter.myLogs
        ? 'Share your first habit achievement, key learning, or daily progress update!'
        : 'Be the first to share an achievement or follow creators to populate your feed.';
    return UiEmptyState(
      message: title,
      detail: subtitle,
      icon: FontAwesomeIcons.compass,
      actionLabel: 'Share First Update',
      actionIcon: FontAwesomeIcons.plus,
      onAction: () => showCreatePostSheet(context),
      variant: UiEmptyStateVariant.hero,
    );
  }
}
