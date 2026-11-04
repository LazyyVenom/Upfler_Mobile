import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/home/screens/home_screen.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';

class FeedTabScreen extends ConsumerWidget {
  const FeedTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider).value ?? 0;
    return UiPage(
      appBar: UiAppBar(
        title: 'Upfler',
        actions: [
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
      body: const HomeScreen(),
    );
  }
}
