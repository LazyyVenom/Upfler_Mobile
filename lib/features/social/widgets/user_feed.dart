import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: const [UserFeedSlivers()],
      ),
    );
  }
}

class UserFeedSlivers extends ConsumerStatefulWidget {
  const UserFeedSlivers({super.key});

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
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
        if (state.loading && posts.isEmpty)
          const SliverToBoxAdapter(
            child: _CenteredText('Loading social feed...'),
          )
        else if (state.error != null && posts.isEmpty)
          SliverToBoxAdapter(
            child: _ErrorBox(
              message: state.error!,
              onRetry: () => notifier.fetchFeed(),
            ),
          )
        else if (posts.isNotEmpty)
          SliverList.separated(
            itemCount: posts.length + (hasMore && state.loading ? 1 : 0),
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              if (index >= posts.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                );
              }
              final post = posts[index];
              return FeedPostCard(key: ValueKey(post.id), post: post);
            },
          )
        else
          SliverToBoxAdapter(child: _EmptyFeed(filter: state.filter)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

class _CenteredText extends StatelessWidget {
  const _CenteredText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Text(
          text,
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: context.ui.textMuted,
          ),
        ),
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: ui.surface.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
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

class _EmptyFeed extends StatelessWidget {
  const _EmptyFeed({required this.filter});

  final FeedFilter filter;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final title = switch (filter) {
      FeedFilter.myLogs => "You haven't posted any updates yet",
      FeedFilter.interests => 'No posts in your interests yet',
      _ => 'No feed activity here yet',
    };
    final subtitle = filter == FeedFilter.myLogs
        ? 'Share your first habit achievement, key learning, or daily progress update!'
        : 'Be the first to share an achievement or follow creators to populate your feed.';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ui.border),
            ),
            child: Center(
              child: FaIcon(
                FontAwesomeIcons.compass,
                size: 22,
                color: ui.textMuted,
              ),
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 16,
              lineHeight: 22,
              color: ui.textHeading,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 14,
              lineHeight: 20,
              color: ui.textMuted,
            ),
          ),
          UiButton(
            label: 'Share First Update',
            leftIcon: const FaIcon(FontAwesomeIcons.plus, size: 12),
            onPressed: () => showCreatePostSheet(context),
          ),
        ],
      ),
    );
  }
}
