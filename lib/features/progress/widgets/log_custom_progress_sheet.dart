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
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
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
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(
          'This tracker no longer exists.',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textMuted,
          ),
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
    final pct = (display.percentage / 100).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: themeColor,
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
                  fontSize: 15,
                  lineHeight: 20,
                  color: ui.textHeading,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            UiPressable(
              onTap: () {
                Navigator.of(context).pop();
                showCustomProgressSheet(context, editItem: item);
              },
              builder: (context, _) => Padding(
                padding: const EdgeInsets.all(8),
                child: FaIcon(
                  FontAwesomeIcons.penToSquare,
                  size: 13,
                  color: ui.textMuted,
                ),
              ),
            ),
            UiPressable(
              onTap: () => _delete(item),
              builder: (context, _) => Padding(
                padding: const EdgeInsets.all(8),
                child: FaIcon(
                  FontAwesomeIcons.trash,
                  size: 12,
                  color: ui.textMuted,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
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
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: pct,
                  minHeight: 6,
                  backgroundColor: ui.surfaceOverlay,
                  color: themeColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                display.valueDisplay,
                style: uiTextStyle(
                  context,
                  fontSize: 11,
                  lineHeight: 14,
                  color: ui.textMuted,
                ),
              ),
            ],
          ),
        ),
        if (state.error != null) ...[
          const SizedBox(height: 12),
          Text(
            state.error!,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
          ),
        ],
        const SizedBox(height: 16),
        Text(
          'Quick Add Progress',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.text,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < chips.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: UiButton(
                  label: '${formatAmount(chips[i])} $unit'.trimRight(),
                  variant: UiButtonVariant.outline,
                  size: UiButtonSize.sm,
                  leftIcon: const FaIcon(FontAwesomeIcons.plus, size: 9),
                  onPressed: () => _quickAdd(chips[i], unit),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _ModeChip(
              label: 'Add Increment (+)',
              selected: !_setMode,
              onTap: () => setState(() => _setMode = false),
            ),
            const SizedBox(width: 6),
            _ModeChip(
              label: 'Set Total (=)',
              selected: _setMode,
              onTap: () => setState(() {
                _setMode = true;
                _exact.text = formatAmount(item.currentValue);
              }),
            ),
            const Spacer(),
            Text(
              'Unit: ${unit.isEmpty ? 'units' : unit}',
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        UiInput(
          controller: _setMode ? _exact : _amount,
          hint: _setMode
              ? 'New total value'
              : 'Amount to add (e.g. ${formatAmount(step)})',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        const SizedBox(height: 8),
        UiInput(controller: _note, hint: 'Optional reflection or note...'),
        const SizedBox(height: 10),
        UiButton(
          label: _setMode ? 'Update Total' : 'Log Progress Update',
          loading: _submitting,
          fullWidth: true,
          onPressed: _submitting ? null : () => _submit(unit),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            FaIcon(
              FontAwesomeIcons.clockRotateLeft,
              size: 11,
              color: ui.textMuted,
            ),
            const SizedBox(width: 6),
            Text(
              'Progress History',
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (history == null)
          const _EmptyNote(text: 'Loading...')
        else if (history.isEmpty)
          const _EmptyNote(text: 'No progress logs yet')
        else
          Column(
            children: [
              for (final log in history)
                Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ui.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: ui.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${log.amount >= 0 ? '+' : ''}${formatAmount(log.amount)} $unit'
                                  .trimRight(),
                              style: uiTextStyle(
                                context,
                                fontSize: 12,
                                lineHeight: 16,
                                color: ui.accent,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              DateFormat('MMM d, h:mm a')
                                  .format(inTimeZone(log.createdAt, timeZone)),
                              style: uiTextStyle(
                                context,
                                fontSize: 10,
                                lineHeight: 12,
                                color: ui.textMuted,
                              ),
                            ),
                            if (log.note != null && log.note!.isNotEmpty)
                              Text(
                                '"${log.note}"',
                                style: uiTextStyle(
                                  context,
                                  fontSize: 11,
                                  lineHeight: 14,
                                  color: ui.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                      UiPressable(
                        onTap: () => ref
                            .read(customProgressProvider.notifier)
                            .deleteLog(item.id, log.id),
                        builder: (context, _) => Padding(
                          padding: const EdgeInsets.all(6),
                          child: FaIcon(
                            FontAwesomeIcons.trash,
                            size: 10,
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

class _ModeChip extends StatelessWidget {
  const _ModeChip({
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
      builder: (context, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? ui.surfaceRaised : ui.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: selected ? ui.accent : ui.border),
        ),
        child: Text(
          label,
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: selected ? ui.text : ui.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _EmptyNote extends StatelessWidget {
  const _EmptyNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ui.border),
      ),
      child: Text(
        text,
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.textMuted,
        ),
      ),
    );
  }
}
