import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/features/goals/widgets/your_goals.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/todays_progress.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/widgets/add_post.dart';
import 'package:upfler_mobile/features/social/widgets/people_with_your_interests.dart';
import 'package:upfler_mobile/features/social/widgets/user_feed.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/widgets/your_todays_tasks.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

const _loadMoreExtent = 400.0;
const _gap = UiSpace.s4;

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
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
    if (_scroll.hasClients && _scroll.position.extentAfter < _loadMoreExtent) {
      ref.read(socialFeedProvider.notifier).loadMore();
    }
  }

  Future<void> _refresh() async {
    await Future.wait([
      _settle(() => ref.read(socialFeedProvider.notifier).fetchFeed()),
      _settle(() => ref.read(myHabitsProvider.notifier).refresh()),
      _settle(() => ref.read(tasksProvider.notifier).fetch()),
      _settle(() => ref.read(goalsProvider.notifier).fetch()),
      _settle(() => ref.refresh(suggestedPeopleProvider.future)),
    ]);
  }

  Future<void> _settle(Future<Object?> Function() action) async {
    try {
      await action();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.ui.base,
      body: _buildFeed(context),
    );
  }

  Widget _buildFeed(BuildContext context) {
    return RefreshIndicator(
      color: context.ui.accent,
      onRefresh: _refresh,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: const [
          SliverPadding(
            padding: EdgeInsets.all(UiSpace.s4),
            sliver: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: _gap,
                    children: [
                      AddPost(),
                      TodaysProgress(),
                      YourTodaysTasks(),
                      YourGoals(),
                      PeopleWithYourInterests(),
                    ],
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: _gap)),
                UserFeedSlivers(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
