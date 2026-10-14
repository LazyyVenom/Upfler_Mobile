import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      spacing: 6,
      children: [
        Text(
          label,
          style: uiTextStyle(
            context,
            fontSize: 14,
            lineHeight: 20,
            color: ui.textHeading,
            fontWeight: FontWeight.w500,
          ),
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
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: pressed ? ui.accent : ui.border),
            ),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(
                    shown,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: uiTextStyle(
                      context,
                      fontSize: 14,
                      lineHeight: 20,
                      color: selectedLabel == null && value.isEmpty
                          ? ui.textMuted
                          : ui.text,
                    ),
                  ),
                ),
                FaIcon(
                  FontAwesomeIcons.chevronDown,
                  size: 12,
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
      spacing: 12,
      children: [
        UiInput(
          controller: _query,
          hint: 'Search',
          onChanged: (_) => setState(() {}),
        ),
        Flexible(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: visible.length,
            itemBuilder: (context, index) {
              final option = visible[index];
              final selected = option.value == widget.selected;
              return UiPressable(
                onTap: () => widget.onPicked(option.value),
                builder: (context, pressed) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  color: pressed ? ui.hover : null,
                  child: Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Text(
                          option.label,
                          style: uiTextStyle(
                            context,
                            fontSize: 14,
                            lineHeight: 20,
                            color: selected ? ui.accent : ui.text,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                      if (selected)
                        FaIcon(
                          FontAwesomeIcons.check,
                          size: 12,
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
