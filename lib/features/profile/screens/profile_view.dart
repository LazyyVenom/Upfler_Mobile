import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_studio_sheet.dart';
import 'package:upfler_mobile/features/goals/providers/goals_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/learnings/providers/learnings_provider.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/moderation/widgets/moderation_menu_button.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/providers/profile_post_count_provider.dart';
import 'package:upfler_mobile/features/profile/providers/public_profile_provider.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_header.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/goals_tab.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/habits_tab.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/learnings_tab.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/posts_tab.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/progress_tab.dart';
import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';
import 'package:upfler_mobile/features/progress/providers/multi_habit_analytics_provider.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/you/providers/profile_appearance_provider.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

enum ProfileTab {
  posts('Posts'),
  habits('Habits'),
  goals('Goals'),
  progress('Progress'),
  learnings('Learnings');

  const ProfileTab(this.label);

  final String label;
}

ProfileTab? profileTabFrom(String? value) {
  for (final tab in ProfileTab.values) {
    if (tab.name == value) return tab;
  }
  return null;
}

class YouProfileScreen extends ConsumerWidget {
  const YouProfileScreen({super.key, this.tab, this.openStudio = false});

  final ProfileTab? tab;
  final bool openStudio;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(profileAppearanceSyncProvider);
    final username = ref.watch(currentUsernameProvider);
    if (username == null) {
      return UiPage(
        body: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            UiAppBar(large: true),
            UiSkeletonProfileHeader(),
            UiSkeletonList(rows: 3),
          ],
        ),
      );
    }
    return ProfileView(
      key: ValueKey('you-$username'),
      username: username,
      mine: true,
      initialTab: tab,
      openStudio: openStudio,
      tabRoot: true,
    );
  }
}

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({
    super.key,
    required this.username,
    required this.mine,
    this.initialTab,
    this.openStudio = false,
    this.tabRoot = false,
  });

  final String username;
  final bool mine;
  final ProfileTab? initialTab;
  final bool openStudio;
  final bool tabRoot;

  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  final _scroll = ScrollController();
  final _drag = ValueNotifier<double>(0);
  late ProfileTab _tab;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab ?? ProfileTab.posts;
    _scroll.addListener(_onScroll);
    _consumeQuery();
  }

  @override
  void didUpdateWidget(ProfileView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.initialTab;
    if (next != null && next != oldWidget.initialTab) {
      setState(() => _tab = next);
    }
    if (widget.openStudio && !oldWidget.openStudio ||
        next != null && next != oldWidget.initialTab) {
      _consumeQuery();
    }
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    _drag.dispose();
    super.dispose();
  }

  void _consumeQuery() {
    if (!widget.mine || !widget.tabRoot) return;
    if (!widget.openStudio && widget.initialTab == null) return;
    final openStudio = widget.openStudio;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.go(youPath);
      if (openStudio) showAvatarStudio(context);
    });
  }

  void _onScroll() {
    if (_tab != ProfileTab.posts) return;
    if (!_scroll.hasClients || _scroll.position.extentAfter >= 400) return;
    if (ref.read(socialFeedProvider).userPostsKey != widget.username) return;
    ref.read(socialFeedProvider.notifier).loadMoreUserPosts();
  }

  Future<void> _refresh() async {
    final username = widget.username;
    ref.invalidate(profilePostCountProvider(username));
    if (widget.mine) {
      switch (_tab) {
        case ProfileTab.habits:
          ref.invalidate(myHabitsProvider);
        case ProfileTab.goals:
          unawaited(ref.read(goalsProvider.notifier).fetch());
        case ProfileTab.progress:
          ref.invalidate(multiHabitAnalyticsProvider);
          unawaited(ref.read(customProgressProvider.notifier).fetchItems());
        case ProfileTab.learnings:
          ref.invalidate(learningsProvider);
        case ProfileTab.posts:
          break;
      }
    }
    if (_tab == ProfileTab.posts) {
      unawaited(
        ref
            .read(socialFeedProvider.notifier)
            .fetchUserPosts(username, size: 10),
      );
    }
    ref.invalidate(publicProfileProvider(username));
    try {
      await ref.read(publicProfileProvider(username).future);
    } on Object catch (error) {
      if (!mounted) return;
      UiToast.of(context)
          .push(text: apiErrorMessage(error, 'Could not load profile.'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final username = widget.username;
    final profile = ref.watch(publicProfileProvider(username));
    final isSignedIn = ref.watch(sessionProvider.select((s) => s.isSignedIn));
    final appBar = UiAppBar(
      title: username,
      large: widget.tabRoot,
      actions: [
        if (widget.mine)
          UiIconAction(
            key: const ValueKey('profile-settings'),
            icon: FontAwesomeIcons.gear,
            semanticLabel: 'Settings',
            onTap: () => context.push('$youPath/settings'),
          ),
        if (!widget.mine && isSignedIn)
          ModerationMenuButton(
            key: const ValueKey('profile-more'),
            username: username,
            reportTarget: UserReportTarget(username),
            reportLabel: 'Report user',
            blockLabel: 'Block user',
            size: UiButtonSize.sm,
            onBlocked: _leaveBlockedProfile,
          ),
      ],
    );
    final header = widget.tabRoot ? appBar : null;
    return UiPage(
      appBar: widget.tabRoot ? null : appBar,
      onRefresh: profile.hasValue ? _refresh : null,
      body: profile.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        loading: () => ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ?header,
            const UiSkeletonProfileHeader(),
            const UiSkeletonList(rows: 3),
          ],
        ),
        error: (error, _) => Column(
          children: [
            ?header,
            Expanded(
              child: UiFailureView(
                error: error,
                showHome: !widget.tabRoot,
                onRetry: () => ref.invalidate(publicProfileProvider(username)),
              ),
            ),
          ],
        ),
        data: (data) => _content(data, header),
      ),
    );
  }

  void _select(ProfileTab tab) => setState(() => _tab = tab);

  void _leaveBlockedProfile() {
    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/feed');
    }
  }

  Widget _content(PublicProfile data, Widget? header) {
    final mine = widget.mine;
    final bottomInset =
        uiTabBarHeight + MediaQuery.viewPaddingOf(context).bottom;
    return UiSwipeTabs(
      index: _tab.index,
      count: ProfileTab.values.length,
      drag: _drag,
      onChanged: (index) => _select(ProfileTab.values[index]),
      child: ListView(
        controller: _scroll,
        padding: EdgeInsets.only(bottom: bottomInset),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          ?header,
          ProfileHeader(
            profile: data,
            mine: mine,
            postsListed: _tab == ProfileTab.posts,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
            child: UiUnderlineTabs<ProfileTab>(
              key: const ValueKey('profile-tabs'),
              tabs: [
                for (final tab in ProfileTab.values)
                  UiUnderlineTab(value: tab, label: tab.label),
              ],
              activeValue: _tab,
              fill: true,
              drag: _drag,
              onChanged: _select,
            ),
          ),
          UiSwipeSlide(
            child: switch (_tab) {
              ProfileTab.posts => PostsTab(username: widget.username),
              ProfileTab.habits => HabitsTab(profile: data, mine: mine),
              ProfileTab.goals => GoalsTab(profile: data, mine: mine),
              ProfileTab.progress => ProgressTab(profile: data, mine: mine),
              ProfileTab.learnings => LearningsTab(profile: data, mine: mine),
            },
          ),
        ],
      ),
    );
  }
}

class UserProfileScreen extends ConsumerWidget {
  const UserProfileScreen({super.key, required this.username, this.tab});

  final String username;
  final ProfileTab? tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mine = ref.watch(currentUsernameProvider) == username;
    return ProfileView(
      key: ValueKey('user-$username-$mine'),
      username: username,
      mine: mine,
      initialTab: tab,
    );
  }
}
