import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/features/profile/models/user_search.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/providers/user_search_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_follow_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _searchDebounce = Duration(milliseconds: 350);
const _searchMaxLength = 25;

class FeedSearchScreen extends ConsumerStatefulWidget {
  const FeedSearchScreen({super.key});

  @override
  ConsumerState<FeedSearchScreen> createState() => _FeedSearchScreenState();
}

class _FeedSearchScreenState extends ConsumerState<FeedSearchScreen> {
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
    return UiPage(
      appBar: const UiAppBar(title: 'Search'),
      body: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.only(top: UiSpace.s2, bottom: UiSpace.s6),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
            child: UiSearchInput(
              controller: _controller,
              placeholder: 'Search people',
              autofocus: true,
              onChanged: _onChanged,
            ),
          ),
          const SizedBox(height: UiSpace.s2),
          if (current.isEmpty)
            const _Suggested()
          else if (current != _term)
            const PersonListSkeleton(rows: 4)
          else
            _Results(term: _term),
        ],
      ),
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
          loading: () => const PersonListSkeleton(rows: 4),
          error: (error, _) => UiFailureInline(
            error: error,
            onRetry: () => ref.invalidate(userSearchProvider(term)),
          ),
          data: (users) {
            if (users.isEmpty) {
              return const UiEmptyState(
                message: 'No people found',
                icon: FontAwesomeIcons.userGroup,
              );
            }
            return PersonList(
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
          loading: () => const PersonListSkeleton(rows: 4),
          error: (error, _) => UiFailureInline(
            error: error,
            onRetry: () => ref.invalidate(suggestedPeopleProvider),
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
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    UiSpace.s4,
                    UiSpace.s2,
                    UiSpace.s4,
                    UiSpace.s1,
                  ),
                  child: UiText(
                    'Suggested people',
                    size: UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: ui.textHeading,
                  ),
                ),
                PersonList(
                  children: [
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
                ),
              ],
            );
          },
        );
  }
}
