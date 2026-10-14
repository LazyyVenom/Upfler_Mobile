import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/custom_progress_sheet.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

Future<void> showLogCustomProgressSheet(
  BuildContext context,
  String trackerId,
) {
  return showUiSheet<void>(
    context,
    title: 'Log Progress',
    builder: (_) => LogCustomProgressForm(trackerId: trackerId),
  );
}

class LogCustomProgressForm extends ConsumerStatefulWidget {
  const LogCustomProgressForm({super.key, required this.trackerId});

  final String trackerId;

  @override
  ConsumerState<LogCustomProgressForm> createState() =>
      _LogCustomProgressFormState();
}

class _LogCustomProgressFormState extends ConsumerState<LogCustomProgressForm> {
  final _amount = TextEditingController();
  final _exact = TextEditingController();
  final _note = TextEditingController();
  bool _setMode = false;
  bool _submitting = false;
  bool _seeded = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref.read(customProgressProvider.notifier)
        ..clearError()
        ..fetchEntries(widget.trackerId);
    });
  }

  @override
  void dispose() {
    _amount.dispose();
    _exact.dispose();
    _note.dispose();
    super.dispose();
  }

  Tracker? _find(CustomProgressState state) {
    for (final item in state.items) {
      if (item.id == widget.trackerId) return item;
    }
    return null;
  }

  Future<void> _quickAdd(double amount, String unit) async {
    final ok = await ref
        .read(customProgressProvider.notifier)
        .addProgress(widget.trackerId, amount, note: _note.text);
    if (!mounted) return;
    if (ok) {
      _note.clear();
      UiToast.of(context)
          .push(text: 'Added +${formatAmount(amount)} $unit'.trimRight());
    }
  }

  Future<void> _submit(String unit) async {
    if (_submitting) return;
    final notifier = ref.read(customProgressProvider.notifier);
    setState(() => _submitting = true);
    bool ok = false;
    String? message;
    if (!_setMode) {
      final num = double.tryParse(_amount.text);
      if (num != null && num != 0) {
        ok = await notifier.addProgress(
          widget.trackerId,
          num,
          note: _note.text,
        );
        message = 'Added +${formatAmount(num)} $unit';
        if (ok) _amount.clear();
      } else {
        ok = true;
      }
    } else {
      final num = double.tryParse(_exact.text);
      if (num != null) {
        ok = await notifier.setCurrentValue(
          widget.trackerId,
          num < 0 ? 0 : num,
          note: _note.text,
        );
        message = 'Updated to ${formatAmount(num)} $unit';
      } else {
        ok = true;
      }
    }
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) {
      _note.clear();
      if (message != null) UiToast.of(context).push(text: message.trimRight());
    } else {
      final error = ref.read(customProgressProvider).error;
      if (error != null) UiToast.of(context).push(text: error);
    }
  }

  Future<void> _delete(Tracker item) async {
    final confirmed = await showUiConfirm(
      context,
      title: 'Delete "${item.title}" and its logs?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final ok = await ref
        .read(customProgressProvider.notifier)
        .deleteItem(item.id);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else {
      final error = ref.read(customProgressProvider).error;
      if (error != null) UiToast.of(context).push(text: error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(customProgressProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    final item = _find(state);
    if (item == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: UiSpace.s6),
        child: UiEmptyState(
          message: 'This tracker no longer exists.',
          variant: UiEmptyStateVariant.compact,
        ),
      );
    }
    if (!_seeded) {
      _seeded = true;
      _exact.text = formatAmount(item.currentValue);
    }
    final display = item.display;
    final unit = item.unitLabel ?? '';
    final themeColor = trackerSeriesColor(ui, item.themeKey);
    final step = item.step > 0 ? item.step : 1.0;
    final chips = [step, step * 2, step * 5, step * 10];
    final history = state.entriesById[item.id];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: UiSpace.s2_5,
              height: UiSpace.s2_5,
              decoration: BoxDecoration(
                color: themeColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: UiSpace.s2),
            Expanded(
              child: UiText(
                item.title,
                size: UiTextSize.base,
                weight: UiWeight.bold,
                color: ui.textHeading,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            UiPressable(
              onTap: () {
                Navigator.of(context).pop();
                showCustomProgressSheet(context, editItem: item);
              },
              builder: (context, _) => Padding(
                padding: const EdgeInsets.all(UiSpace.s2),
                child: FaIcon(
                  FontAwesomeIcons.penToSquare,
                  size: UiIconSize.md,
                  color: ui.textMuted,
                ),
              ),
            ),
            UiPressable(
              onTap: () => _delete(item),
              builder: (context, _) => Padding(
                padding: const EdgeInsets.all(UiSpace.s2),
                child: FaIcon(
                  FontAwesomeIcons.trash,
                  size: UiIconSize.sm,
                  color: ui.textMuted,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: UiSpace.s3),
        Container(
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
                  UiText(
                    display.percentageDisplay,
                    size: UiTextSize.xs,
                    weight: UiWeight.bold,
                    color: trackerSeriesTextColor(ui, item.themeKey),
                  ),
                ],
              ),
              const SizedBox(height: UiSpace.s2),
              UiProgressCapsule(
                value: display.percentage,
                size: UiProgressCapsuleSize.sm,
                color: themeColor,
              ),
              const SizedBox(height: UiSpace.s1_5),
              UiText(
                display.valueDisplay,
                size: UiTextSize.s11,
                color: ui.textMuted,
              ),
            ],
          ),
        ),
        if (state.error != null) ...[
          const SizedBox(height: UiSpace.s3),
          UiEmptyState(
            message: state.error!,
            messageColor: ui.danger,
            variant: UiEmptyStateVariant.compact,
          ),
        ],
        const SizedBox(height: UiSpace.s4),
        UiText(
          'Quick Add Progress',
          size: UiTextSize.xs,
          weight: UiWeight.semibold,
          color: ui.text,
        ),
        const SizedBox(height: UiSpace.s2),
        Row(
          children: [
            for (var i = 0; i < chips.length; i++) ...[
              if (i > 0) const SizedBox(width: UiSpace.s2),
              Expanded(
                child: UiButton(
                  label: '${formatAmount(chips[i])} $unit'.trimRight(),
                  variant: UiButtonVariant.outline,
                  size: UiButtonSize.sm,
                  leftIcon: const FaIcon(
                    FontAwesomeIcons.plus,
                    size: UiIconSize.xs,
                  ),
                  onPressed: () => _quickAdd(chips[i], unit),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: UiSpace.s4),
        Row(
          children: [
            UiChip(
              label: 'Add Increment (+)',
              selected: !_setMode,
              onTap: () => setState(() => _setMode = false),
            ),
            const SizedBox(width: UiSpace.s1_5),
            UiChip(
              label: 'Set Total (=)',
              selected: _setMode,
              onTap: () => setState(() {
                _setMode = true;
                _exact.text = formatAmount(item.currentValue);
              }),
            ),
            const Spacer(),
            UiText(
              'Unit: ${unit.isEmpty ? 'units' : unit}',
              size: UiTextSize.s11,
              color: ui.textMuted,
            ),
          ],
        ),
        const SizedBox(height: UiSpace.s2_5),
        UiInput(
          controller: _setMode ? _exact : _amount,
          hint: _setMode
              ? 'New total value'
              : 'Amount to add (e.g. ${formatAmount(step)})',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        const SizedBox(height: UiSpace.s2),
        UiInput(controller: _note, hint: 'Optional reflection or note...'),
        const SizedBox(height: UiSpace.s2_5),
        UiButton(
          label: _setMode ? 'Update Total' : 'Log Progress Update',
          loading: _submitting,
          fullWidth: true,
          onPressed: _submitting ? null : () => _submit(unit),
        ),
        const SizedBox(height: UiSpace.s5),
        Row(
          children: [
            FaIcon(
              FontAwesomeIcons.clockRotateLeft,
              size: UiIconSize.xs,
              color: ui.textMuted,
            ),
            const SizedBox(width: UiSpace.s1_5),
            UiText(
              'Progress History',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.text,
            ),
          ],
        ),
        const SizedBox(height: UiSpace.s2),
        if (history == null)
          const UiEmptyState(
            message: 'Loading...',
            variant: UiEmptyStateVariant.box,
          )
        else if (history.isEmpty)
          const UiEmptyState(
            message: 'No progress logs yet',
            variant: UiEmptyStateVariant.box,
          )
        else
          Column(
            children: [
              for (final log in history)
                Container(
                  margin: const EdgeInsets.only(bottom: UiSpace.s1_5),
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                  decoration: BoxDecoration(
                    color: ui.surface,
                    borderRadius: UiRadius.brXl,
                    border: Border.all(color: ui.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UiText(
                              '${log.amount >= 0 ? '+' : ''}${formatAmount(log.amount)} $unit'
                                  .trimRight(),
                              size: UiTextSize.xs,
                              weight: UiWeight.bold,
                              color: ui.accent,
                            ),
                            UiText(
                              DateFormat('MMM d, h:mm a')
                                  .format(inTimeZone(log.createdAt, timeZone)),
                              size: UiTextSize.s10,
                              color: ui.textMuted,
                            ),
                            if (log.note != null && log.note!.isNotEmpty)
                              UiText(
                                '"${log.note}"',
                                size: UiTextSize.s11,
                                color: ui.textSecondary,
                              ),
                          ],
                        ),
                      ),
                      UiPressable(
                        onTap: () => ref
                            .read(customProgressProvider.notifier)
                            .deleteLog(item.id, log.id),
                        builder: (context, _) => Padding(
                          padding: const EdgeInsets.all(UiSpace.s1_5),
                          child: FaIcon(
                            FontAwesomeIcons.trash,
                            size: UiIconSize.xs,
                            color: ui.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
