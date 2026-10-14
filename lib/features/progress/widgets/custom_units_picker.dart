import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/tracker_unit.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';
import 'package:upfler_mobile/features/progress/providers/custom_units_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class CustomUnitsPicker extends ConsumerStatefulWidget {
  const CustomUnitsPicker({
    super.key,
    required this.selectedUnit,
    required this.selectedPosition,
    required this.onSelectUnit,
  });

  final String selectedUnit;
  final UnitPosition selectedPosition;
  final void Function(String unit, UnitPosition position) onSelectUnit;

  @override
  ConsumerState<CustomUnitsPicker> createState() => _CustomUnitsPickerState();
}

class _CustomUnitsPickerState extends ConsumerState<CustomUnitsPicker> {
  final _newLabel = TextEditingController();
  late final _unitController = TextEditingController(text: widget.selectedUnit);
  String _tab = 'all';
  bool _adding = false;
  UnitPosition _newPosition = UnitPosition.suffix;

  @override
  void didUpdateWidget(CustomUnitsPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_unitController.text != widget.selectedUnit) {
      _unitController.value = TextEditingValue(
        text: widget.selectedUnit,
        selection: TextSelection.collapsed(offset: widget.selectedUnit.length),
      );
    }
  }

  @override
  void dispose() {
    _unitController.dispose();
    _newLabel.dispose();
    super.dispose();
  }

  Future<void> _saveCustom() async {
    final clean = _newLabel.text.trim();
    if (clean.isEmpty) return;
    final created = await ref
        .read(customUnitsProvider.notifier)
        .addCustomUnit(label: clean, value: clean, position: _newPosition);
    if (created == null || !mounted) return;
    widget.onSelectUnit(created.value, created.position);
    _newLabel.clear();
    setState(() => _adding = false);
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final units = ref.watch(customUnitsProvider);
    final all = [...units.customUnits, ...units.standardUnits];
    final categories = units.standardUnits
        .map((u) => u.category)
        .where((c) => c.isNotEmpty && c != 'custom')
        .toSet()
        .toList();
    final filtered = all.where((u) {
      if (_tab == 'all') return true;
      if (_tab == 'custom') return !u.isSystem;
      return u.category == _tab;
    }).toList();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Unit of Measure',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              _PositionChip(
                label: 'Prefix',
                selected: widget.selectedPosition == UnitPosition.prefix,
                onTap: () => widget.onSelectUnit(
                  widget.selectedUnit,
                  UnitPosition.prefix,
                ),
              ),
              const SizedBox(width: 6),
              _PositionChip(
                label: 'Suffix',
                selected: widget.selectedPosition == UnitPosition.suffix,
                onTap: () => widget.onSelectUnit(
                  widget.selectedUnit,
                  UnitPosition.suffix,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: UiInput(
                  controller: _unitController,
                  hint: 'Type or pick a unit (e.g. Chapters, Pages, ₹)',
                  onChanged: (value) =>
                      widget.onSelectUnit(value, widget.selectedPosition),
                ),
              ),
              const SizedBox(width: 8),
              UiButton(
                label: 'Custom',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.sm,
                leftIcon: const FaIcon(FontAwesomeIcons.plus, size: 8),
                onPressed: () => setState(() => _adding = !_adding),
              ),
            ],
          ),
          if (_adding) ...[
            const SizedBox(height: 8),
            UiInput(
              controller: _newLabel,
              hint: 'e.g. Chapters, Cups, PRs, Coins',
              maxLength: 16,
              onSubmitted: (_) => _saveCustom(),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _PositionChip(
                  label: 'After (10 Ch)',
                  selected: _newPosition == UnitPosition.suffix,
                  onTap: () =>
                      setState(() => _newPosition = UnitPosition.suffix),
                ),
                const SizedBox(width: 6),
                _PositionChip(
                  label: 'Before (\$10)',
                  selected: _newPosition == UnitPosition.prefix,
                  onTap: () =>
                      setState(() => _newPosition = UnitPosition.prefix),
                ),
                const Spacer(),
                UiButton(
                  label: 'Save & Pick Unit',
                  size: UiButtonSize.sm,
                  onPressed: _saveCustom,
                ),
              ],
            ),
          ],
          if (units.error != null) ...[
            const SizedBox(height: 6),
            Text(
              units.error!,
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.danger,
              ),
            ),
          ],
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _PositionChip(
                  label: 'All',
                  selected: _tab == 'all',
                  onTap: () => setState(() => _tab = 'all'),
                ),
                const SizedBox(width: 6),
                _PositionChip(
                  label: 'My Custom (${units.customUnits.length})',
                  selected: _tab == 'custom',
                  onTap: () => setState(() => _tab = 'custom'),
                ),
                for (final category in categories) ...[
                  const SizedBox(width: 6),
                  _PositionChip(
                    label: category[0].toUpperCase() + category.substring(1),
                    selected: _tab == category,
                    onTap: () => setState(() => _tab = category),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (filtered.isEmpty)
            Text(
              'No units in this category. Tap "Custom" to add your own.',
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 14,
                color: ui.textMuted,
              ),
            )
          else
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final unit in filtered)
                  _UnitChip(
                    unit: unit,
                    selected:
                        widget.selectedUnit.trim().toLowerCase() ==
                        unit.value.trim().toLowerCase(),
                    onTap: () => widget.onSelectUnit(unit.value, unit.position),
                    onRemove: unit.isSystem
                        ? null
                        : () => ref
                              .read(customUnitsProvider.notifier)
                              .removeCustomUnit(unit.id),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _PositionChip extends StatelessWidget {
  const _PositionChip({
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
      builder: (context, pressed) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? ui.accentMuted : ui.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? ui.accent.withValues(alpha: 0.3) : ui.border,
          ),
        ),
        child: Text(
          label,
          style: uiTextStyle(
            context,
            fontSize: 11,
            lineHeight: 14,
            color: selected ? ui.accent : ui.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _UnitChip extends StatelessWidget {
  const _UnitChip({
    required this.unit,
    required this.selected,
    required this.onTap,
    this.onRemove,
  });

  final TrackerUnit unit;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? ui.accentMuted : ui.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: selected ? ui.accent : ui.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              FaIcon(FontAwesomeIcons.check, size: 9, color: ui.accent),
              const SizedBox(width: 4),
            ],
            Text(
              unit.label,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: selected ? ui.accent : ui.text,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            if (onRemove != null) ...[
              const SizedBox(width: 4),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onRemove,
                child: FaIcon(
                  FontAwesomeIcons.xmark,
                  size: 9,
                  color: ui.textMuted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
