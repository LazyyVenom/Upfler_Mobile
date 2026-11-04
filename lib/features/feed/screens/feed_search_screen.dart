import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/profile/models/user_search.dart';
import 'package:upfler_mobile/features/social/providers/post_search_provider.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/providers/user_search_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/feed_post_card.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _searchDebounce = Duration(milliseconds: 350);
const _searchMaxLength = 25;
const _postSearchMaxLength = 100;
const _loadMoreExtent = 400.0;

enum _SearchMode { people, posts }

class FeedSearchScreen extends ConsumerStatefulWidget {
  const FeedSearchScreen({super.key});

  @override
  ConsumerState<FeedSearchScreen> createState() => _FeedSearchScreenState();
}

class _FeedSearchScreenState extends ConsumerState<FeedSearchScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  Timer? _timer;
  String _term = '';
  _SearchMode _mode = _SearchMode.people;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_mode != _SearchMode.posts || _term.isEmpty || _current != _term) {
      return;
    }
    if (_scroll.hasClients && _scroll.position.extentAfter < _loadMoreExtent) {
      ref.read(postSearchProvider(_term).notifier).loadMore();
    }
  }

  String get _current {
    final trimmed = _controller.text.trim();
    final max = _mode == _SearchMode.posts
        ? _postSearchMaxLength
        : _searchMaxLength;
    return trimmed.length > max ? trimmed.substring(0, max) : trimmed;
  }

  void _setMode(_SearchMode mode) {
    _timer?.cancel();
    setState(() {
      _mode = mode;
      _term = _current;
    });
  }

  void _onChanged(String _) {
    _timer?.cancel();
    if (_current.isEmpty) {
      setState(() => _term = '');
      return;
    }
    _timer = Timer(_searchDebounce, () {
      if (!mounted) return;
      setState(() => _term = _current);
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    final posts = _mode == _SearchMode.posts;
    return UiPage(
      appBar: const UiAppBar(title: 'Search'),
      body: ListView(
        controller: _scroll,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s2,
          UiSpace.s4,
          UiSpace.s6,
        ),
        children: [
          UiSearchInput(
            controller: _controller,
            placeholder: posts ? 'Search posts' : 'Search people',
            autofocus: true,
            onChanged: _onChanged,
          ),
          const SizedBox(height: UiSpace.s3),
          UiSegmentedToggle<_SearchMode>(
            size: UiSegmentedSize.sm,
            activeValue: _mode,
            onChanged: _setMode,
            options: const [
              UiSegmentedOption(value: _SearchMode.people, label: 'People'),
              UiSegmentedOption(value: _SearchMode.posts, label: 'Posts'),
            ],
          ),
          const SizedBox(height: UiSpace.s4),
          if (posts)
            if (current.isEmpty)
              const UiEmptyState(
                message: 'Search posts by title or content',
                icon: FontAwesomeIcons.magnifyingGlass,
              )
            else if (current != _term)
              const UiSkeletonPost()
            else
              _PostResults(term: _term)
          else if (current.isEmpty)
            const _Suggested()
          else if (current != _term)
            const UiSkeletonBlock(rows: 4, rowHeight: 56)
          else
            _Results(term: _term),
        ],
      ),
    );
  }
}

class _PostResults extends ConsumerWidget {
  const _PostResults({required this.term});

  final String term;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postSearchProvider(term));
    if (state.posts.isEmpty) {
      if (state.loading) {
        return const Column(children: [UiSkeletonPost(), UiSkeletonPost()]);
      }
      if (state.error != null) {
        return UiEmptyState(
          message: state.error!,
          actionLabel: 'Retry',
          onAction: () => ref.read(postSearchProvider(term).notifier).retry(),
        );
      }
      return const UiEmptyState(
        message: 'No posts found',
        icon: FontAwesomeIcons.noteSticky,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        for (final post in state.posts)
          FeedPostCard(key: ValueKey(post.id), post: post, searchTerm: term),
        if (state.loading) const UiSkeletonPost(),
        if (state.error != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: UiSpace.s2,
            children: [
              UiText(
                state.error!,
                size: UiTextSize.xs,
                color: context.ui.textMuted,
              ),
              UiButton(
                label: 'Retry',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.xs,
                onPressed: () =>
                    ref.read(postSearchProvider(term).notifier).retry(),
              ),
            ],
          ),
      ],
    );
  }
}

String _searchName(UserSearch user) => [
  user.firstName,
  user.lastName,
].where((p) => p != null && p.isNotEmpty).join(' ');

class _Results extends ConsumerWidget {
  const _Results({required this.term});

  final String term;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(userSearchProvider(term))
        .when(
          loading: () => const UiSkeletonBlock(rows: 4, rowHeight: 56),
          error: (_, _) => const UiEmptyState(
            message: 'Could not search',
            variant: UiEmptyStateVariant.compact,
          ),
          data: (users) {
            if (users.isEmpty) {
              return const UiEmptyState(
                message: 'No people found',
                icon: FontAwesomeIcons.userGroup,
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s2,
              children: [
                for (final user in users)
                  PersonRow(
                    key: ValueKey(user.username),
                    username: user.username,
                    name: _searchName(user),
                    avatarUrl: user.avatarUrl,
                  ),
              ],
            );
          },
        );
  }
}

class _Suggested extends ConsumerWidget {
  const _Suggested();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    return ref
        .watch(suggestedPeopleProvider)
        .when(
          loading: () => const UiSkeletonBlock(rows: 4, rowHeight: 56),
          error: (_, _) => const UiEmptyState(
            message: 'Could not load members',
            variant: UiEmptyStateVariant.compact,
          ),
          data: (people) {
            if (people.users.isEmpty) {
              return UiEmptyState(
                message: 'No suggestions right now',
                icon: FontAwesomeIcons.userCheck,
                iconColor: ui.accent,
                messageColor: ui.textHeading,
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s2,
              children: [
                UiText(
                  'Suggested people',
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                ),
                for (final user in people.users)
                  PersonRow(
                    key: ValueKey(user.username),
                    username: user.username,
                    name: user.name,
                    avatarUrl: user.avatarUrl,
                    trailing: UiFollowButton(
                      isFollowing: people.isFollowing(user.username),
                      size: UiFollowButtonSize.xs,
                      onToggle: () => runSocialAction(
                        context,
                        () => ref
                            .read(suggestedPeopleProvider.notifier)
                            .toggleFollow(user.username),
                        failure: 'Could not update follow',
                      ),
                    ),
                  ),
              ],
            );
          },
        );
  }
}
