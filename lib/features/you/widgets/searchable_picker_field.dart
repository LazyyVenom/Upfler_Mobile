import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PickerOption {
  const PickerOption({required this.value, required this.label});

  final String value;
  final String label;
}

class SearchablePickerField extends StatelessWidget {
  const SearchablePickerField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.placeholder = '',
  });

  final String label;
  final List<PickerOption> options;
  final String value;
  final ValueChanged<String> onChanged;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final selectedLabel = options
        .where((option) => option.value == value)
        .map((option) => option.label)
        .firstOrNull;
    final shown = selectedLabel ?? (value.isEmpty ? placeholder : value);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s1_5,
      children: [
        UiText(
          label,
          size: UiTextSize.sm,
          weight: UiWeight.medium,
          color: ui.textHeading,
        ),
        UiPressable(
          onTap: () async {
            final picked = await showUiSheet<String>(
              context,
              title: label,
              builder: (sheetContext) => _PickerList(
                options: options,
                selected: value,
                onPicked: (picked) => Navigator.of(sheetContext).pop(picked),
              ),
            );
            if (picked != null) {
              onChanged(picked);
            }
          },
          builder: (context, pressed) => Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: UiSpace.s3_5),
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: UiRadius.brXl,
              border: Border.all(color: pressed ? ui.accent : ui.border),
            ),
            child: Row(
              spacing: UiSpace.s2,
              children: [
                Expanded(
                  child: UiText(
                    shown,
                    size: UiTextSize.sm,
                    color: selectedLabel == null && value.isEmpty
                        ? ui.textMuted
                        : ui.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                FaIcon(
                  FontAwesomeIcons.chevronDown,
                  size: UiIconSize.sm,
                  color: ui.textMuted,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PickerList extends StatefulWidget {
  const _PickerList({
    required this.options,
    required this.selected,
    required this.onPicked,
  });

  final List<PickerOption> options;
  final String selected;
  final ValueChanged<String> onPicked;

  @override
  State<_PickerList> createState() => _PickerListState();
}

class _PickerListState extends State<_PickerList> {
  final TextEditingController _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final needle = _query.text.trim().toLowerCase();
    final visible = needle.isEmpty
        ? widget.options
        : widget.options
              .where((option) => option.label.toLowerCase().contains(needle))
              .toList();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s3,
      children: [
        UiSearchInput(
          controller: _query,
          placeholder: 'Search',
          onChanged: (_) => setState(() {}),
        ),
        Flexible(
          child: ListView.builder(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            shrinkWrap: true,
            itemCount: visible.length,
            itemBuilder: (context, index) {
              final option = visible[index];
              final selected = option.value == widget.selected;
              return UiPressable(
                onTap: () => widget.onPicked(option.value),
                builder: (context, pressed) => Container(
                  padding: const EdgeInsets.all(UiSpace.s3),
                  color: pressed ? ui.hover : null,
                  child: Row(
                    spacing: UiSpace.s2,
                    children: [
                      Expanded(
                        child: UiText(
                          option.label,
                          size: UiTextSize.sm,
                          weight: selected
                              ? UiWeight.semibold
                              : UiWeight.normal,
                          color: selected ? ui.accent : ui.text,
                        ),
                      ),
                      if (selected)
                        FaIcon(
                          FontAwesomeIcons.check,
                          size: UiIconSize.sm,
                          color: ui.accent,
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
