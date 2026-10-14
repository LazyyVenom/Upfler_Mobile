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
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const _searchDebounce = Duration(milliseconds: 350);
const _searchMaxLength = 25;

class PeopleWithYourInterests extends StatelessWidget {
  const PeopleWithYourInterests({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Text(
            'Cool People',
            style: uiTextStyle(
              context,
              fontSize: 14,
              lineHeight: 20,
              color: ui.textHeading,
              fontWeight: FontWeight.w600,
            ),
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
    final ui = context.ui;
    final current = _current;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        UiInput(
          controller: _controller,
          hint: 'Search people',
          size: UiInputSize.sm,
          maxLength: _searchMaxLength,
          onChanged: _onChanged,
          prefix: FaIcon(
            FontAwesomeIcons.magnifyingGlass,
            size: 11,
            color: ui.textMuted,
          ),
        ),
        if (current.isNotEmpty) _results(current),
      ],
    );
  }

  Widget _results(String current) {
    final ui = context.ui;
    if (current != _term) return const _Notice('Searching...');
    final results = ref.watch(userSearchProvider(_term));
    return results.when(
      loading: () => const _Notice('Searching...'),
      error: (_, _) => const _Notice('Could not search'),
      data: (users) {
        if (users.isEmpty) return const _Notice('No people found');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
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
      loading: () => const _Notice('Finding members...'),
      error: (_, _) => const _Notice('Could not load members'),
      data: (people) {
        if (people.users.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ui.surface.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ui.borderSubtle),
            ),
            child: Column(
              spacing: 8,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: ui.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ui.accent.withValues(alpha: 0.2)),
                  ),
                  child: Center(
                    child: FaIcon(
                      FontAwesomeIcons.userCheck,
                      size: 13,
                      color: ui.accent,
                    ),
                  ),
                ),
                Text(
                  'No suggestions right now',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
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
    return UiButton(
      label: following ? 'Following' : 'Follow',
      variant: following ? UiButtonVariant.outline : UiButtonVariant.secondary,
      size: UiButtonSize.xs,
      leftIcon: FaIcon(
        following ? FontAwesomeIcons.userCheck : FontAwesomeIcons.userPlus,
        size: 11,
        color: context.ui.accent,
      ),
      onPressed: () => runSocialAction(
        context,
        () => ref
            .read(suggestedPeopleProvider.notifier)
            .toggleFollow(user.username),
        failure: 'Could not update follow',
      ),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/u/$username'),
              child: Row(
                spacing: 10,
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
                        Text(
                          name.isEmpty ? '@$username' : name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: uiTextStyle(
                            context,
                            fontSize: 12,
                            lineHeight: 16,
                            color: ui.textHeading,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '@$username',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: uiTextStyle(
                            context,
                            fontSize: 11,
                            lineHeight: 14,
                            color: ui.textMuted,
                          ),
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

class _Notice extends StatelessWidget {
  const _Notice(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Text(
          text,
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: context.ui.textFaded,
          ),
        ),
      ),
    );
  }
}
