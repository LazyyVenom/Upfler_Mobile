import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_tab_count.dart';

enum UiUnderlineTabsSize { sm, md }

class UiUnderlineTab<T> {
  const UiUnderlineTab({required this.value, required this.label, this.count});

  final T value;
  final String label;
  final int? count;
}

class UiUnderlineTabs<T> extends StatelessWidget {
  const UiUnderlineTabs({
    super.key,
    required this.tabs,
    required this.activeValue,
    this.onChanged,
    this.size = UiUnderlineTabsSize.md,
    this.fill = false,
  });

  final List<UiUnderlineTab<T>> tabs;
  final T activeValue;
  final ValueChanged<T>? onChanged;
  final UiUnderlineTabsSize size;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isSmall = size == UiUnderlineTabsSize.sm;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: ui.border)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (fill) {
            return Row(
              children: [
                for (final tab in tabs)
                  Expanded(
                    child: _UiUnderlineTab(
                      tab: tab,
                      active: tab.value == activeValue,
                      small: true,
                      fill: true,
                      onTap: onChanged == null
                          ? null
                          : () => onChanged!(tab.value),
                    ),
                  ),
              ],
            );
          }
          final compact = isSmall || constraints.maxWidth < UiBreakpoint.sm;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: IntrinsicWidth(
                child: Row(
                  spacing: UiSpace.s1,
                  children: [
                    for (final tab in tabs)
                      Flexible(
                        child: _UiUnderlineTab(
                          tab: tab,
                          active: tab.value == activeValue,
                          small: compact,
                          onTap: onChanged == null
                              ? null
                              : () => onChanged!(tab.value),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _UiUnderlineTab<T> extends StatelessWidget {
  const _UiUnderlineTab({
    required this.tab,
    required this.active,
    required this.small,
    required this.onTap,
    this.fill = false,
  });

  final UiUnderlineTab<T> tab;
  final bool active;
  final bool small;
  final bool fill;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final foreground = active ? ui.text : ui.textMuted;
    final count = tab.count;
    final textSize = small ? UiTextSize.xs : UiTextSize.sm;
    final weight = active
        ? UiWeight.semibold
        : small
        ? UiWeight.normal
        : UiWeight.medium;

    return Semantics(
      button: true,
      selected: active,
      enabled: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: UiMotion.fast,
          curve: UiMotion.curve,
          padding: EdgeInsets.symmetric(
            horizontal: fill
                ? UiSpace.s1
                : small
                ? UiSpace.s2_5
                : UiSpace.s3_5,
            vertical: small ? UiSpace.s1_5 : UiSpace.s2,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: UiBorder.thick,
                color: active ? ui.bold : ui.surface.withValues(alpha: 0),
              ),
            ),
          ),
          child: Row(
            mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: UiSpace.s1_5,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    tab.label,
                    style: context.text(
                      textSize,
                      weight: weight,
                      color: foreground,
                    ),
                    maxLines: 1,
                    softWrap: false,
                  ),
                ),
              ),
              if (count != null) UiTabCount(count: count, active: active),
            ],
          ),
        ),
      ),
    );
  }
}
