import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/providers/profile_appearance_provider.dart';
import 'package:upfler_mobile/features/you/widgets/you_profile_header.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_settings_group.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(profileAppearanceSyncProvider);
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      backgroundColor: context.ui.base,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
              child: UiPageHeader(
                title: 'You',
                actions: [
                  UiIconAction(
                    icon: FontAwesomeIcons.gear,
                    semanticLabel: 'Settings',
                    onTap: () => context.push('/you/settings'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                color: context.ui.accent,
                onRefresh: () =>
                    ref.read(sessionProvider.notifier).refreshUser(),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    UiSpace.s4,
                    UiSpace.s4,
                    UiSpace.s4,
                    UiSpace.s8,
                  ),
                  children: [
                    if (user == null)
                      const UiSkeleton(height: 80)
                    else
                      YouProfileHeader(user: user),
                    const SizedBox(height: UiSpace.s4),
                    UiSettingsGroup(
                      items: [
                        UiSettingsItem(
                          icon: FontAwesomeIcons.chartLine,
                          title: 'Progress',
                          onTap: () => context.push('/you/progress'),
                        ),
                        UiSettingsItem(
                          icon: FontAwesomeIcons.lightbulb,
                          title: 'Learnings',
                          onTap: () => context.push('/you/learnings'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
