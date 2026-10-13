import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui_colors.dart';

class UiDropdownOption<T> {
  const UiDropdownOption({
    required this.value,
    required this.label,
    this.icon,
    this.disabled = false,
  });

  final T value;
  final String label;
  final Widget? icon;
  final bool disabled;
}

class UiDropdown<T> extends StatelessWidget {
  const UiDropdown({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.placeholder = 'Select an option',
    this.icon,
    this.compact = false,
  });

  final List<UiDropdownOption<T>> options;
  final T? value;
  final ValueChanged<T>? onChanged;
  final String placeholder;
  final Widget? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final selected = options
        .where((option) => option.value == value)
        .firstOrNull;
    final enabled = onChanged != null;

    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(ui.surface),
        elevation: const WidgetStatePropertyAll(0),
        padding: const WidgetStatePropertyAll(EdgeInsets.all(4)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: ui.border),
          ),
        ),
      ),
      menuChildren: [
        for (final option in options)
          _UiDropdownItem<T>(
            option: option,
            selected: option.value == value,
            onSelected: onChanged,
            compact: compact,
          ),
      ],
      builder: (context, controller, _) {
        final isOpen = controller.isOpen;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled
              ? () => isOpen ? controller.close() : controller.open()
              : null,
          child: Opacity(
            opacity: enabled ? 1 : 0.5,
            child: Container(
              padding: compact
                  ? const EdgeInsets.symmetric(horizontal: 10, vertical: 6)
                  : const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: ui.surface,
                border: Border.all(color: isOpen ? ui.borderBold : ui.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                spacing: 10,
                children: [
                  if (icon != null)
                    IconTheme(
                      data: IconThemeData(
                        color: ui.textMuted,
                        size: compact ? 12 : 14,
                      ),
                      child: icon!,
                    ),
                  if (selected?.icon != null) selected!.icon!,
                  Expanded(
                    child: Text(
                      selected?.label ?? placeholder,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: compact ? 12 : 14,
                        fontWeight: FontWeight.w500,
                        color: ui.text,
                      ),
                    ),
                  ),
                  FaIcon(
                    FontAwesomeIcons.chevronDown,
                    size: compact ? 10 : 12,
                    color: ui.textMuted,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _UiDropdownItem<T> extends StatelessWidget {
  const _UiDropdownItem({
    required this.option,
    required this.selected,
    required this.onSelected,
    required this.compact,
  });

  final UiDropdownOption<T> option;
  final bool selected;
  final ValueChanged<T>? onSelected;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final enabled = !option.disabled && onSelected != null;
    return MenuItemButton(
      onPressed: enabled ? () => onSelected!(option.value) : null,
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(0, 32)),
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12, vertical: compact ? 4 : 6),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        backgroundColor: WidgetStatePropertyAll(
          selected ? ui.accentMuted : ui.surface,
        ),
        overlayColor: WidgetStatePropertyAll(ui.hover),
      ),
      child: Opacity(
        opacity: option.disabled ? 0.4 : 1,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            if (option.icon != null) option.icon!,
            Text(
              option.label,
              style: TextStyle(
                fontSize: compact ? 12 : 14,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? ui.accent : ui.text,
              ),
            ),
            if (selected)
              FaIcon(FontAwesomeIcons.check, size: 12, color: ui.accent),
          ],
        ),
      ),
    );
  }
}
