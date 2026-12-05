import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/moderation/models/blocked_user.dart';
import 'package:upfler_mobile/features/moderation/providers/blocked_users_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class BlockedUsersScreen extends ConsumerWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blocked = ref.watch(blockedUsersProvider);
    return UiPage(
      appBar: const UiAppBar(title: 'Blocked users'),
      body: blocked.when(
        skipLoadingOnRefresh: true,
        loading: () => const PersonListSkeleton(),
        error: (error, _) => UiFailureInline(
          error: error,
          onRetry: () => ref.invalidate(blockedUsersProvider),
        ),
        data: (users) => users.isEmpty
            ? const UiEmptyState(
                message: "You haven't blocked anyone",
                description:
                    "When you block someone, they can't see your profile or "
                    "posts, and you won't see theirs.",
              )
            : ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: UiSpace.s3),
                itemCount: users.length,
                separatorBuilder: (context, index) => const PersonRowDivider(),
                itemBuilder: (context, index) =>
                    _BlockedUserRow(user: users[index]),
              ),
      ),
    );
  }
}

class _BlockedUserRow extends ConsumerWidget {
  const _BlockedUserRow({required this.user});

  final BlockedUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PersonRow(
      key: ValueKey('blocked-${user.username}'),
      username: user.username,
      name: user.name,
      avatarUrl: user.avatarUrl,
      trailing: UiButton(
        key: ValueKey('unblock-${user.username}'),
        label: 'Unblock',
        variant: UiButtonVariant.outline,
        size: UiButtonSize.xs,
        onPressed: () => runSocialAction(context, () async {
          final toast = UiToast.of(context);
          await ref.read(blockedUsersProvider.notifier).unblock(user.username);
          toast.push(text: 'Unblocked @${user.username}');
        }, failure: 'Could not unblock @${user.username}'),
      ),
    );
  }
}
