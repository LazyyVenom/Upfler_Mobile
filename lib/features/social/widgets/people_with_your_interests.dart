import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/profile/models/suggested_user.dart';
import 'package:upfler_mobile/features/profile/models/user_search.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/providers/user_search_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';
import 'package:upfler_mobile/features/social/widgets/social_follow_button.dart';

const _searchDebounce = Duration(milliseconds: 350);
const _searchMaxLength = 25;

class PeopleWithYourInterests extends StatelessWidget {
  const PeopleWithYourInterests({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UiSpace.s4),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s3,
        children: [
          UiText(
            'Cool People',
            size: UiTextSize.sm,
            weight: UiWeight.semibold,
            color: ui.textHeading,
          ),
          const _UserSearchBox(),
          const _SuggestedList(),
        ],
      ),
    );
  }
}

class _UserSearchBox extends ConsumerStatefulWidget {
  const _UserSearchBox();

  @override
  ConsumerState<_UserSearchBox> createState() => _UserSearchBoxState();
}

class _UserSearchBoxState extends ConsumerState<_UserSearchBox> {
  final _controller = TextEditingController();
  Timer? _timer;
  String _term = '';

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  String get _current {
    final trimmed = _controller.text.trim();
    return trimmed.length > _searchMaxLength
        ? trimmed.substring(0, _searchMaxLength)
        : trimmed;
  }

  void _onChanged(String _) {
    _timer?.cancel();
    _timer = Timer(_searchDebounce, () {
      if (!mounted) return;
      setState(() => _term = _current);
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s1_5,
      children: [
        UiSearchInput(
          controller: _controller,
          placeholder: 'Search people',
          size: UiInputSize.sm,
          onChanged: _onChanged,
        ),
        if (current.isNotEmpty) _results(current),
      ],
    );
  }

  Widget _results(String current) {
    final ui = context.ui;
    if (current != _term) {
      return const UiEmptyState(
        message: 'Searching...',
        variant: UiEmptyStateVariant.compact,
      );
    }
    final results = ref.watch(userSearchProvider(_term));
    return results.when(
      loading: () => const UiEmptyState(
        message: 'Searching...',
        variant: UiEmptyStateVariant.compact,
      ),
      error: (_, _) => const UiEmptyState(
        message: 'Could not search',
        variant: UiEmptyStateVariant.compact,
      ),
      data: (users) {
        if (users.isEmpty) {
          return const UiEmptyState(
            message: 'No people found',
            variant: UiEmptyStateVariant.compact,
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: UiSpace.s1_5,
          children: [
            for (final user in users)
              _PersonRow(
                key: ValueKey(user.username),
                username: user.username,
                name: _searchName(user),
                avatarUrl: user.avatarUrl,
                trailing: null,
                surface: ui.surface,
              ),
          ],
        );
      },
    );
  }
}

String _searchName(UserSearch user) => [
  user.firstName,
  user.lastName,
].where((p) => p != null && p.isNotEmpty).join(' ');

class _SuggestedList extends ConsumerWidget {
  const _SuggestedList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final async = ref.watch(suggestedPeopleProvider);
    return async.when(
      loading: () => const UiEmptyState(
        message: 'Finding members...',
        variant: UiEmptyStateVariant.compact,
      ),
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
          spacing: UiSpace.s1_5,
          children: [
            for (final user in people.users)
              _PersonRow(
                key: ValueKey(user.username),
                username: user.username,
                name: user.name,
                avatarUrl: user.avatarUrl,
                surface: ui.surface,
                trailing: _FollowToggle(
                  user: user,
                  following: people.isFollowing(user.username),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _FollowToggle extends ConsumerWidget {
  const _FollowToggle({required this.user, required this.following});

  final SuggestedUser user;
  final bool following;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SocialFollowButton(
      isFollowing: following,
      size: UiFollowButtonSize.xs,
      onToggle: () => ref
          .read(suggestedPeopleProvider.notifier)
          .toggleFollow(user.username),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    super.key,
    required this.username,
    required this.name,
    required this.avatarUrl,
    required this.surface,
    required this.trailing,
  });

  final String username;
  final String name;
  final String? avatarUrl;
  final Color surface;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s2_5,
        vertical: UiSpace.s2,
      ),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/u/$username'),
              child: Row(
                spacing: UiSpace.s2_5,
                children: [
                  UserAvatar(
                    src: avatarUrl,
                    name: name,
                    username: username,
                    size: 32,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UiText(
                          name.isEmpty ? '@$username' : name,
                          size: UiTextSize.xs,
                          weight: UiWeight.semibold,
                          color: ui.textHeading,
                          maxLines: 1,
                        ),
                        UiText(
                          '@$username',
                          size: UiTextSize.s11,
                          color: ui.textMuted,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
