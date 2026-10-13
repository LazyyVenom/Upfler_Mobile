import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';
import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/custom_units_picker.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

Future<void> showCustomProgressSheet(
  BuildContext context, {
  Tracker? editItem,
}) {
  return showUiSheet<void>(
    context,
    title: editItem == null
        ? 'Create Custom Progress'
        : 'Edit Progress Tracker',
    builder: (_) => CustomProgressForm(editItem: editItem),
  );
}

class CustomProgressForm extends ConsumerStatefulWidget {
  const CustomProgressForm({super.key, this.editItem});

  final Tracker? editItem;

  @override
  ConsumerState<CustomProgressForm> createState() => _CustomProgressFormState();
}

class _CustomProgressFormState extends ConsumerState<CustomProgressForm> {
  late final _title = TextEditingController(text: widget.editItem?.title ?? '');
  late final _target = TextEditingController(
    text: widget.editItem == null ? '20' : _plain(widget.editItem!.targetValue),
  );
  late final _current = TextEditingController(
    text: widget.editItem == null ? '0' : _plain(widget.editItem!.currentValue),
  );
  late final _step = TextEditingController(
    text: widget.editItem == null ? '1' : _plain(widget.editItem!.step),
  );
  late String _unit = widget.editItem?.unitLabel ?? 'Chapters';
  late UnitPosition _position =
      widget.editItem?.unitPosition ?? UnitPosition.suffix;
  late ColorThemeKey _theme =
      widget.editItem?.themeKey ?? ColorThemeKey.emerald;
  String? _error;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(customProgressProvider.notifier).clearError(),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _target.dispose();
    _current.dispose();
    _step.dispose();
    super.dispose();
  }

  static String _plain(double value) =>
      value % 1 == 0 ? value.toInt().toString() : value.toString();

  Future<void> _submit() async {
    final cleanTitle = _title.text.trim();
    if (cleanTitle.isEmpty) {
      setState(
        () => _error =
            "Please enter a title (e.g. 'Book Chapters', 'Emergency Fund')",
      );
      return;
    }
    final target = double.tryParse(_target.text);
    if (target == null || target <= 0) {
      setState(() => _error = 'Target value must be greater than 0');
      return;
    }
    final current = max(0.0, double.tryParse(_current.text) ?? 0);
    final parsedStep = double.tryParse(_step.text) ?? 0;
    final step = parsedStep > 0 ? max(0.01, parsedStep) : 1.0;
    final unit = _unit.trim();

    setState(() {
      _submitting = true;
      _error = null;
    });
    final notifier = ref.read(customProgressProvider.notifier);
    final bool ok;
    if (widget.editItem == null) {
      ok = await notifier.addItem(
        TrackerCreate(
          title: cleanTitle,
          targetValue: target,
          unitLabel: unit.isEmpty ? null : unit,
          unitPosition: _position,
          step: step,
          colorTheme: _theme.name,
        ),
        currentValue: current,
      );
    } else {
      ok = await notifier.updateItem(
        widget.editItem!.id,
        TrackerUpdate(
          title: cleanTitle,
          targetValue: target,
          unitLabel: unit.isEmpty ? null : unit,
          clearUnitLabel: unit.isEmpty,
          unitPosition: _position,
          step: step,
          colorTheme: _theme.name,
        ),
        currentValue: current,
      );
    }
    if (!mounted) return;
    setState(() => _submitting = false);
    final message = ref.read(customProgressProvider).error;
    if (ok) {
      if (message != null) UiToast.of(context).push(text: message);
      Navigator.of(context).pop();
    } else {
      setState(() => _error = message ?? 'Failed to save tracker');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final themeColor = trackerSeriesColor(ui, _theme);
    final previewTarget = double.tryParse(_target.text) ?? 100;
    final previewCurrent = double.tryParse(_current.text) ?? 0;
    final previewPct = previewTarget > 0
        ? min(1.0, previewCurrent / previewTarget)
        : 0.0;
    final preview = formatProgressDisplay(
      currentValue: previewCurrent,
      targetValue: previewTarget,
      unit: _unit,
      unitPosition: _position,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Track book chapters, savings goals, course modules, or any milestone at your own pace.',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textMuted,
          ),
        ),
        const SizedBox(height: 16),
        if (_error != null) ...[
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: ui.danger.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
            ),
            child: Text(
              _error!,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.danger,
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        Text(
          'Card Preview',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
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
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: themeColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _title.text.trim().isEmpty
                          ? 'Example: Book Chapters'
                          : _title.text.trim(),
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
                    '${(previewPct * 100).toStringAsFixed(1)}%',
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: trackerSeriesTextColor(ui, _theme),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: previewPct,
                  minHeight: 6,
                  backgroundColor: ui.surfaceOverlay,
                  color: themeColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                preview.valueDisplay,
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
        const SizedBox(height: 16),
        UiInput(
          label: 'Tracker Name *',
          controller: _title,
          hint: 'e.g. Book Chapters: Designing Data Systems',
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: UiInput(
                label: 'Target Total *',
                controller: _target,
                hint: 'e.g. 24',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: UiInput(
                label: 'Current Progress',
                controller: _current,
                hint: 'e.g. 0',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        CustomUnitsPicker(
          selectedUnit: _unit,
          selectedPosition: _position,
          onSelectUnit: (unit, position) => setState(() {
            _unit = unit;
            _position = position;
          }),
        ),
        const SizedBox(height: 12),
        UiInput(
          label: 'Default Increment Step',
          controller: _step,
          hint: 'e.g. 1 (or 5000 for savings)',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        const SizedBox(height: 4),
        Text(
          'The amount added when tapping the quick "+" button on the card.',
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: ui.textMuted,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Card Theme',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final key in ColorThemeKey.values) ...[
              Expanded(
                child: _ThemeSwatch(
                  label: colorThemeLabel(key),
                  color: trackerSeriesColor(ui, key),
                  selected: _theme == key,
                  onTap: () => setState(() => _theme = key),
                ),
              ),
              if (key != ColorThemeKey.values.last) const SizedBox(width: 6),
            ],
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: UiButton(
                label: 'Cancel',
                variant: UiButtonVariant.outline,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: UiButton(
                label: widget.editItem == null
                    ? 'Create Tracker'
                    : 'Save Changes',
                loading: _submitting,
                onPressed: _submitting ? null : _submit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? ui.surfaceRaised : ui.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? ui.accent : ui.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: selected
                  ? FaIcon(
                      FontAwesomeIcons.check,
                      size: 10,
                      color: ui.accentContrast,
                    )
                  : null,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: uiTextStyle(
                context,
                fontSize: 10,
                lineHeight: 12,
                color: ui.text,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
