import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
import 'ui_text.dart';

const double _listMaxHeight = 240;

Widget _identity(Widget menu) => menu;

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
    this.wrapMenu,
  });

  final List<UiDropdownOption<T>> options;
  final T? value;
  final ValueChanged<T>? onChanged;
  final String placeholder;
  final Widget? icon;
  final bool compact;
  final Widget Function(Widget menu)? wrapMenu;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final selected = options
        .where((option) => option.value == value)
        .firstOrNull;
    final enabled = onChanged != null;
    final textSize = compact ? UiTextSize.xs : UiTextSize.sm;

    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(ui.surface),
        surfaceTintColor: WidgetStatePropertyAll(ui.surface),
        shadowColor: WidgetStatePropertyAll(ui.scrim),
        elevation: const WidgetStatePropertyAll(UiSpace.s1),
        padding: const WidgetStatePropertyAll(EdgeInsets.all(UiSpace.s1)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: UiRadius.brXl,
            side: BorderSide(color: ui.border, width: UiBorder.width),
          ),
        ),
      ),
      menuChildren: [
        (wrapMenu ?? _identity)(
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: _listMaxHeight),
            child: SingleChildScrollView(
              primary: false,
              child: IntrinsicWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final option in options)
                      _UiDropdownItem<T>(
                        option: option,
                        selected: option.value == value,
                        onSelected: onChanged,
                        compact: compact,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
      builder: (context, controller, _) {
        final isOpen = controller.isOpen;
        return Semantics(
          button: true,
          enabled: enabled,
          expanded: isOpen,
          child: UiPressable(
            onTap: enabled
                ? () => isOpen ? controller.close() : controller.open()
                : null,
            builder: (context, pressed) {
              final borderColor = isOpen || pressed ? ui.borderBold : ui.border;
              return Opacity(
                opacity: enabled ? 1 : 0.5,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: UiSpace.s8),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: ui.surface,
                      borderRadius: UiRadius.brXl,
                      border: Border.all(
                        color: borderColor,
                        width: UiBorder.width,
                      ),
                      boxShadow: [
                        ...UiShadow.xs,
                        if (isOpen)
                          BoxShadow(
                            color: ui.borderBold,
                            spreadRadius: UiBorder.width,
                          ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: compact ? UiSpace.s2_5 : UiSpace.s3_5,
                        vertical: compact ? UiSpace.s1_5 : UiSpace.s2,
                      ),
                      child: Row(
                        spacing: UiSpace.s2_5,
                        children: [
                          if (icon != null)
                            IconTheme(
                              data: IconThemeData(
                                color: ui.textMuted,
                                size: compact ? UiIconSize.sm : UiIconSize.md,
                              ),
                              child: icon!,
                            ),
                          if (selected?.icon != null) selected!.icon!,
                          Expanded(
                            child: UiText(
                              selected?.label ?? placeholder,
                              size: textSize,
                              weight: UiWeight.medium,
                              color: ui.text,
                              maxLines: 1,
                            ),
                          ),
                          AnimatedRotation(
                            turns: isOpen ? 0.5 : 0,
                            duration: UiMotion.normal,
                            curve: UiMotion.curve,
                            child: FaIcon(
                              FontAwesomeIcons.chevronDown,
                              size: compact ? UiIconSize.xs : UiIconSize.sm,
                              color: ui.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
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
    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      child: UiPressable(
        onTap: enabled
            ? () {
                MenuController.maybeOf(context)?.close();
                onSelected!(option.value);
              }
            : null,
        builder: (context, pressed) => Opacity(
          opacity: option.disabled ? 0.4 : 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: selected
                  ? ui.accent.withValues(alpha: 0.12)
                  : pressed
                  ? ui.hover
                  : null,
              borderRadius: UiRadius.brLg,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s3,
                vertical: UiSpace.s1_5,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: UiSpace.s2,
                children: [
                  if (option.icon != null) option.icon!,
                  UiText(
                    option.label,
                    size: compact ? UiTextSize.xs : UiTextSize.sm,
                    weight: selected ? UiWeight.semibold : UiWeight.normal,
                    color: selected ? ui.accent : ui.text,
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
          ),
        ),
      ),
    );
  }
}
