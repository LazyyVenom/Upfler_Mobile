import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/today_habit_rings.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/user_feed.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_tabs.dart';

const _loadMoreExtent = 400.0;

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  final _scroll = ScrollController();
  final _drag = ValueNotifier<double>(0);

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
    _drag.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scroll.hasClients && _scroll.position.extentAfter < _loadMoreExtent) {
      ref.read(socialFeedProvider.notifier).loadMore();
    }
  }

  Future<void> _refresh() async {
    await Future.wait([
      _settle(() => ref.read(socialFeedProvider.notifier).fetchFeed()),
      _settle(() => ref.read(myHabitsProvider.notifier).refresh()),
      _settle(() => ref.refresh(suggestedPeopleProvider.future)),
      _settle(() => ref.read(unreadCountProvider.notifier).refresh()),
    ]);
  }

  Future<void> _settle(Future<Object?> Function() action) async {
    try {
      await action();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final unread = ref.watch(unreadCountProvider).value ?? 0;
    final filter = ref.watch(socialFeedProvider.select((s) => s.filter));
    return UiPage(
      onRefresh: _refresh,
      body: UiSwipeTabs(
        index: FeedFilter.values.indexOf(filter),
        count: FeedFilter.values.length,
        drag: _drag,
        onChanged: (index) => ref
            .read(socialFeedProvider.notifier)
            .setFilter(FeedFilter.values[index]),
        child: CustomScrollView(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: UiAppBar(
                title: 'Upfler',
                large: true,
                actions: [
                  UiIconAction(
                    icon: FontAwesomeIcons.squarePlus,
                    semanticLabel: 'New post',
                    onTap: () => showCreatePostSheet(context),
                  ),
                  UiIconAction(
                    icon: FontAwesomeIcons.magnifyingGlass,
                    semanticLabel: 'Search',
                    onTap: () => context.push('/feed/search'),
                  ),
                  UiIconAction(
                    icon: FontAwesomeIcons.bookmark,
                    semanticLabel: 'Saved',
                    onTap: () => context.push('/feed/saved'),
                  ),
                  UiIconAction(
                    icon: FontAwesomeIcons.bell,
                    semanticLabel: 'Notifications',
                    badgeCount: unread,
                    onTap: () => context.push('/feed/notifications'),
                  ),
                ],
              ),
            ),
            const SliverToBoxAdapter(child: TodayHabitRings()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                UiSpace.s4,
                UiSpace.s2,
                UiSpace.s4,
                UiSpace.s4,
              ),
              sliver: UserFeedSlivers(drag: _drag),
            ),
          ],
        ),
      ),
    );
  }
}
