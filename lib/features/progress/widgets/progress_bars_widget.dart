import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/custom_progress_sheet.dart';
import 'package:upfler_mobile/features/progress/widgets/log_custom_progress_sheet.dart';
import 'package:upfler_mobile/features/progress/widgets/progress_section.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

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

    return ProgressSection(
      heading: 'Progress',
      action: UiButton(
        label: 'New',
        variant: UiButtonVariant.outline,
        size: UiButtonSize.xs,
        leftIcon: FaIcon(FontAwesomeIcons.plus, size: 8, color: ui.accent),
        onPressed: () => showCustomProgressSheet(context),
      ),
      child: Builder(
        builder: (context) {
          if (state.loading && items.isEmpty) {
            return _Note(text: 'Loading...', color: ui.textMuted);
          }
          if (state.error != null && items.isEmpty) {
            return Column(
              children: [
                Text(
                  state.error!,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.danger,
                  ),
                ),
                const SizedBox(height: 8),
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
                Text(
                  'No progress trackers yet',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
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
                  padding: const EdgeInsets.only(bottom: 8),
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
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ui.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (completed) ...[
                  const SizedBox(width: 6),
                  FaIcon(FontAwesomeIcons.check, size: 9, color: ui.accent),
                ],
                const SizedBox(width: 8),
                Text(
                  display.percentageDisplay,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: trackerSeriesTextColor(ui, item.themeKey),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 6),
                UiPressable(
                  onTap: onQuickAdd,
                  builder: (context, _) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: flashing ? ui.accent : ui.surfaceOverlay,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: ui.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FaIcon(
                          FontAwesomeIcons.plus,
                          size: 7,
                          color: flashing ? ui.accentContrast : ui.textMuted,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          flashing ? 'Added!' : formatStep(step),
                          style: uiTextStyle(
                            context,
                            fontSize: 10,
                            lineHeight: 12,
                            color: flashing ? ui.accentContrast : ui.text,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: display.percentage / 100,
                      minHeight: 6,
                      backgroundColor: ui.surfaceOverlay,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  display.valueDisplay.isEmpty ? unit : display.valueDisplay,
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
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

class _Note extends StatelessWidget {
  const _Note({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: uiTextStyle(context, fontSize: 12, lineHeight: 16, color: color),
    );
  }
}
