import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/custom_progress_sheet.dart';
import 'package:upfler_mobile/features/progress/widgets/log_custom_progress_sheet.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class ProgressBarsWidget extends ConsumerStatefulWidget {
  const ProgressBarsWidget({super.key});

  @override
  ConsumerState<ProgressBarsWidget> createState() => _ProgressBarsWidgetState();
}

class _ProgressBarsWidgetState extends ConsumerState<ProgressBarsWidget> {
  String? _justIncrementedId;
  Timer? _flashTimer;

  @override
  void dispose() {
    _flashTimer?.cancel();
    super.dispose();
  }

  Future<void> _quickIncrement(Tracker item) async {
    final ok = await ref
        .read(customProgressProvider.notifier)
        .addProgress(item.id, item.step > 0 ? item.step : 1);
    if (!mounted) return;
    if (!ok) {
      final message = ref.read(customProgressProvider).error;
      if (message != null) UiToast.of(context).push(text: message);
      return;
    }
    setState(() => _justIncrementedId = item.id);
    _flashTimer?.cancel();
    _flashTimer = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _justIncrementedId = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(customProgressProvider);
    final items = state.items;

    return UiSectionCard(
      heading: 'Progress',
      actions: [
        UiButton(
          label: 'New',
          variant: UiButtonVariant.outline,
          size: UiButtonSize.xs,
          leftIcon: FaIcon(
            FontAwesomeIcons.plus,
            size: UiIconSize.xs,
            color: ui.accent,
          ),
          onPressed: () => showCustomProgressSheet(context),
        ),
      ],
      child: Builder(
        builder: (context) {
          if (state.loading && items.isEmpty) {
            return const UiSkeletonBlock(rows: 3, rowHeight: 32);
          }
          if (state.error != null && items.isEmpty) {
            return Column(
              children: [
                UiEmptyState(
                  message: state.error!,
                  messageColor: ui.danger,
                  variant: UiEmptyStateVariant.compact,
                ),
                const SizedBox(height: UiSpace.s2),
                UiButton(
                  label: 'Retry',
                  variant: UiButtonVariant.outline,
                  size: UiButtonSize.xs,
                  onPressed: () =>
                      ref.read(customProgressProvider.notifier).fetchItems(),
                ),
              ],
            );
          }
          if (items.isEmpty) {
            return Column(
              children: [
                UiText(
                  'No progress trackers yet',
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.text,
                ),
                const SizedBox(height: UiSpace.s2),
                UiButton(
                  label: 'Create Tracker',
                  size: UiButtonSize.sm,
                  onPressed: () => showCustomProgressSheet(context),
                ),
              ],
            );
          }
          return Column(
            children: [
              for (final item in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: UiSpace.s2),
                  child: _TrackerRow(
                    item: item,
                    flashing: _justIncrementedId == item.id,
                    onTap: () => showLogCustomProgressSheet(context, item.id),
                    onQuickAdd: () => _quickIncrement(item),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TrackerRow extends StatelessWidget {
  const _TrackerRow({
    required this.item,
    required this.flashing,
    required this.onTap,
    required this.onQuickAdd,
  });

  final Tracker item;
  final bool flashing;
  final VoidCallback onTap;
  final VoidCallback onQuickAdd;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final display = item.display;
    final color = trackerSeriesColor(ui, item.themeKey);
    final step = item.step > 0 ? item.step : 1.0;
    final completed = display.percentage >= 100;
    final unit = item.unitLabel ?? '';

    return UiPressable(
      onTap: onTap,
      builder: (context, _) => Container(
        padding: const EdgeInsets.all(UiSpace.s3),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: UiRadius.brXl,
          border: Border.all(color: ui.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: UiSpace.s1_5,
                  height: UiSpace.s1_5,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: UiSpace.s2),
                Expanded(
                  child: UiText(
                    item.title,
                    size: UiTextSize.xs,
                    weight: UiWeight.semibold,
                    color: ui.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (item.publishingType != null) ...[
                  const SizedBox(width: UiSpace.s1_5),
                  UiPublishingBadge(type: item.publishingType),
                ],
                if (completed) ...[
                  const SizedBox(width: UiSpace.s1_5),
                  FaIcon(
                    FontAwesomeIcons.check,
                    size: UiIconSize.xs,
                    color: ui.accent,
                  ),
                ],
                const SizedBox(width: UiSpace.s2),
                UiText(
                  display.percentageDisplay,
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  color: trackerSeriesTextColor(ui, item.themeKey),
                ),
                const SizedBox(width: UiSpace.s1_5),
                UiPressable(
                  onTap: onQuickAdd,
                  builder: (context, _) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: UiSpace.s1_5,
                      vertical: UiSpace.s1,
                    ),
                    decoration: BoxDecoration(
                      color: flashing ? ui.accent : ui.surfaceOverlay,
                      borderRadius: UiRadius.brMd,
                      border: Border.all(color: ui.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FaIcon(
                          FontAwesomeIcons.plus,
                          size: UiIconSize.xs,
                          color: flashing ? ui.accentContrast : ui.textMuted,
                        ),
                        const SizedBox(width: UiSpace.s1),
                        UiText(
                          flashing ? 'Added!' : formatStep(step),
                          size: UiTextSize.s10,
                          weight: UiWeight.bold,
                          color: flashing ? ui.accentContrast : ui.text,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: UiSpace.s2),
            Row(
              children: [
                Expanded(
                  child: UiProgressCapsule(
                    value: display.percentage,
                    max: 100,
                    size: UiProgressCapsuleSize.sm,
                    color: color,
                  ),
                ),
                const SizedBox(width: UiSpace.s2_5),
                UiText(
                  display.valueDisplay.isEmpty ? unit : display.valueDisplay,
                  size: UiTextSize.s11,
                  weight: UiWeight.medium,
                  color: ui.textMuted,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String formatStep(double step) =>
    step % 1 == 0 ? step.toInt().toString() : step.toString();
