import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/providers/interests_provider.dart';
import 'package:upfler_mobile/features/you/widgets/you_section.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class InterestsSection extends ConsumerWidget {
  const InterestsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final async = ref.watch(interestsProvider);
    final state = async.value;
    final selectedCount = state?.selected.length ?? 0;
    return YouSection(
      icon: FontAwesomeIcons.tags,
      title: 'Interests & Focus Areas',
      trailing: Text(
        '$selectedCount selected',
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.textMuted,
          fontWeight: FontWeight.w500,
        ),
      ),
      children: [
        if (state == null && async.isLoading)
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              UiSkeleton(width: 96, height: 30, radius: 12),
              UiSkeleton(width: 120, height: 30, radius: 12),
              UiSkeleton(width: 84, height: 30, radius: 12),
            ],
          )
        else if (state != null)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in state.categories)
                _InterestChip(
                  label: category.name,
                  selected: state.selected.contains(category.id),
                  onTap: () =>
                      ref.read(interestsProvider.notifier).toggle(category.id),
                ),
            ],
          ),
      ],
    );
  }
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) {
        final foreground = selected ? ui.accentContrast : ui.textMuted;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? ui.accent : ui.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected
                  ? ui.accent
                  : (pressed ? ui.borderBold : ui.border),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              if (selected)
                FaIcon(FontAwesomeIcons.check, size: 9, color: foreground),
              Text(
                label,
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: foreground,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
