import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/near/near_routes.dart';
import 'package:upfler_mobile/features/near/providers/near_providers.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class NearLink extends StatelessWidget {
  const NearLink({super.key, this.label = 'Near you', this.habitId});

  final String label;
  final String? habitId;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Semantics(
      button: true,
      child: UiCard(
        size: UiCardSize.lg,
        onTap: () =>
            context.push(tabPath(context, nearSubPath(habitId: habitId))),
        child: Row(
          spacing: UiSpace.s3,
          children: [
            FaIcon(
              FontAwesomeIcons.locationDot,
              size: UiIconSize.md,
              color: ui.accent,
            ),
            Expanded(
              child: UiText(
                label,
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.text,
              ),
            ),
            FaIcon(
              FontAwesomeIcons.chevronRight,
              size: UiIconSize.sm,
              color: ui.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class NearHabitLink extends ConsumerWidget {
  const NearHabitLink({super.key, required this.templateId});

  final String templateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(nearHabitCountProvider(templateId)).value;
    if (result == null || (result.enabled && result.count == 0)) {
      return const SizedBox.shrink();
    }
    final label = switch (result) {
      (enabled: false, count: _) => 'Find people near you',
      (enabled: true, count: 1) => '1 person near you does this',
      _ => '${result.count} people near you do this',
    };
    return Padding(
      padding: const EdgeInsets.only(top: UiSpace.s4),
      child: NearLink(label: label, habitId: templateId),
    );
  }
}
