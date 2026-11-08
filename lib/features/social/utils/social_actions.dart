import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

String postShareUrl(String postId) => '${Env.shareOrigin}/p/$postId';

String learningShareUrl(String learningId) =>
    '${Env.shareOrigin}/l/$learningId';

void goToLogin(BuildContext context) {
  final from = GoRouterState.of(context).uri.toString();
  context.go(Uri(path: '/login', queryParameters: {'from': from}).toString());
}

Future<void> runSocialAction(
  BuildContext context,
  Future<void> Function() action, {
  required String failure,
}) async {
  try {
    await action();
  } catch (error) {
    if (!context.mounted || isCancelled(error)) return;
    UiToast.of(context).push(text: apiErrorMessage(error, failure));
  }
}

Future<void> copyPostLink(BuildContext context, String postId) =>
    copyShareLink(context, postShareUrl(postId));

Future<void> copyLearningLink(BuildContext context, String learningId) =>
    copyShareLink(context, learningShareUrl(learningId));

Future<void> copyShareLink(BuildContext context, String url) async {
  final toast = UiToast.of(context);
  try {
    await Clipboard.setData(ClipboardData(text: url));
    toast.push(
      text: 'Link copied',
      icon: const FaIcon(FontAwesomeIcons.link, size: UiIconSize.sm),
    );
  } catch (_) {
    toast.push(text: 'Could not copy link');
  }
}
