import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/learnings/providers/learning_detail_provider.dart';
import 'package:upfler_mobile/features/moderation/data/moderation_repository.dart';
import 'package:upfler_mobile/features/moderation/models/report_target.dart';
import 'package:upfler_mobile/features/moderation/providers/blocked_users_provider.dart';
import 'package:upfler_mobile/features/moderation/widgets/report_sheet.dart';
import 'package:upfler_mobile/features/near/providers/near_providers.dart';
import 'package:upfler_mobile/features/notifications/providers/notifications_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';
import 'package:upfler_mobile/features/profile/providers/follow_list_provider.dart';
import 'package:upfler_mobile/features/profile/providers/profile_post_count_provider.dart';
import 'package:upfler_mobile/features/profile/providers/public_profile_provider.dart';
import 'package:upfler_mobile/features/social/providers/post_comments_provider.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';
import 'package:upfler_mobile/features/social/providers/user_search_provider.dart';
import 'package:upfler_mobile/features/social/utils/social_actions.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

const reportThanksMessage = "Thanks — we'll review this within 24 hours";

Future<void> startReport(
  BuildContext context,
  ReportTarget target, {
  required String title,
}) async {
  final sent = await showUiSheet<bool>(
    context,
    title: title,
    builder: (_) => ReportSheet(target: target),
  );
  if (sent != true || !context.mounted) return;
  UiToast.of(context).push(text: reportThanksMessage);
}

Future<void> startBlock(
  BuildContext context,
  String username, {
  VoidCallback? onBlocked,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final toast = UiToast.of(context);
  final confirmed = await showUiConfirm(
    context,
    title: 'Block @$username?',
    message:
        "They won't be able to see your profile or posts, and you won't see "
        "theirs. They won't be notified.",
    confirmLabel: 'Block',
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  await runSocialAction(context, () async {
    await container.read(moderationRepositoryProvider).block(username);
    onBlocked?.call();
    forgetBlockedUser(container, username);
    toast.push(text: 'Blocked @$username');
  }, failure: 'Could not block @$username');
}

void forgetBlockedUser(ProviderContainer container, String username) {
  container.read(socialFeedProvider.notifier).removeAuthor(username);
  container
    ..invalidate(publicProfileProvider(username))
    ..invalidate(profilePostCountProvider(username))
    ..invalidate(followListProvider)
    ..invalidate(suggestedPeopleProvider)
    ..invalidate(nearPeopleProvider)
    ..invalidate(nearHabitCountProvider)
    ..invalidate(userSearchProvider)
    ..invalidate(learningDetailProvider)
    ..invalidate(postCommentsProvider)
    ..invalidate(blockedUsersProvider);
  unawaited(container.read(notificationsProvider.notifier).reload());
  unawaited(container.read(unreadCountProvider.notifier).refresh());
}
