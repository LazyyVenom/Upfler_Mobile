import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/tracker_unit.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';
import 'package:upfler_mobile/features/progress/providers/custom_units_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              UiText(
                'Unit of Measure',
                size: UiTextSize.xs,
                weight: UiWeight.semibold,
                color: ui.text,
              ),
              const Spacer(),
              UiChip(
                label: 'Prefix',
                selected: widget.selectedPosition == UnitPosition.prefix,
                onTap: () => widget.onSelectUnit(
                  widget.selectedUnit,
                  UnitPosition.prefix,
                ),
              ),
              const SizedBox(width: UiSpace.s1_5),
              UiChip(
                label: 'Suffix',
                selected: widget.selectedPosition == UnitPosition.suffix,
                onTap: () => widget.onSelectUnit(
                  widget.selectedUnit,
                  UnitPosition.suffix,
                ),
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s2),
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
              const SizedBox(width: UiSpace.s2),
              UiButton(
                label: 'Custom',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.sm,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.plus,
                  size: UiIconSize.xs,
                ),
                onPressed: () => setState(() => _adding = !_adding),
              ),
            ],
          ),
          if (_adding) ...[
            const SizedBox(height: UiSpace.s2),
            UiInput(
              controller: _newLabel,
              hint: 'e.g. Chapters, Cups, PRs, Coins',
              maxLength: 16,
              onSubmitted: (_) => _saveCustom(),
            ),
            const SizedBox(height: UiSpace.s2),
            Row(
              children: [
                UiChip(
                  label: 'After (10 Ch)',
                  selected: _newPosition == UnitPosition.suffix,
                  onTap: () =>
                      setState(() => _newPosition = UnitPosition.suffix),
                ),
                const SizedBox(width: UiSpace.s1_5),
                UiChip(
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
            const SizedBox(height: UiSpace.s1_5),
            UiEmptyState(
              message: units.error!,
              messageColor: ui.danger,
              variant: UiEmptyStateVariant.compact,
            ),
          ],
          const SizedBox(height: UiSpace.s2),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                UiChip(
                  label: 'All',
                  selected: _tab == 'all',
                  onTap: () => setState(() => _tab = 'all'),
                ),
                const SizedBox(width: UiSpace.s1_5),
                UiChip(
                  label: 'My Custom (${units.customUnits.length})',
                  selected: _tab == 'custom',
                  onTap: () => setState(() => _tab = 'custom'),
                ),
                for (final category in categories) ...[
                  const SizedBox(width: UiSpace.s1_5),
                  UiChip(
                    label: category[0].toUpperCase() + category.substring(1),
                    selected: _tab == category,
                    onTap: () => setState(() => _tab = category),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: UiSpace.s2),
          if (filtered.isEmpty)
            const UiEmptyState(
              message:
                  'No units in this category. Tap "Custom" to add your own.',
              variant: UiEmptyStateVariant.compact,
            )
          else
            Wrap(
              spacing: UiSpace.s1_5,
              runSpacing: UiSpace.s1_5,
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
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        UiChip(
          label: unit.label,
          selected: selected,
          leadingIcon: selected
              ? const FaIcon(FontAwesomeIcons.check, size: UiIconSize.xs)
              : null,
          onTap: onTap,
        ),
        if (onRemove != null) ...[
          const SizedBox(width: UiSpace.s1),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRemove,
            child: FaIcon(
              FontAwesomeIcons.xmark,
              size: UiIconSize.xs,
              color: ui.textMuted,
            ),
          ),
        ],
      ],
    );
  }
}
