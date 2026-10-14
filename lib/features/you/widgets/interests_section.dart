import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/providers/interests_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

class InterestsSection extends ConsumerWidget {
  const InterestsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(interestsProvider);
    final state = async.value;
    final selectedCount = state?.selected.length ?? 0;
    return UiSectionCard(
      icon: FontAwesomeIcons.tags,
      heading: 'Interests & Focus Areas',
      count: '$selectedCount selected',
      child: state == null && async.isLoading
          ? const Wrap(
              spacing: UiSpace.s2,
              runSpacing: UiSpace.s2,
              children: [
                UiSkeleton(width: 96, height: 30, radius: UiRadius.xl),
                UiSkeleton(width: 120, height: 30, radius: UiRadius.xl),
                UiSkeleton(width: 84, height: 30, radius: UiRadius.xl),
              ],
            )
          : state == null
          ? const SizedBox.shrink()
          : Wrap(
              spacing: UiSpace.s2,
              runSpacing: UiSpace.s2,
              children: [
                for (final category in state.categories)
                  UiChip(
                    label: category.name,
                    selected: state.selected.contains(category.id),
                    leadingIcon: state.selected.contains(category.id)
                        ? const FaIcon(
                            FontAwesomeIcons.check,
                            size: UiIconSize.xs,
                          )
                        : null,
                    onTap: () => ref
                        .read(interestsProvider.notifier)
                        .toggle(category.id),
                  ),
              ],
            ),
    );
  }
}
