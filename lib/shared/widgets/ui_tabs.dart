import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_segmented_toggle.dart';
import 'ui_tab_count.dart';
import 'ui_underline_tabs.dart';

enum UiTabsVariant { segmented, pill, underline }

class UiTab {
  const UiTab({required this.label, this.icon, this.count});

  final String label;
  final Widget? icon;
  final int? count;
}

class UiTabs extends StatelessWidget {
  const UiTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
    this.variant = UiTabsVariant.segmented,
    this.compact = false,
    this.expand = true,
    this.drag,
  });

  final List<UiTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final UiTabsVariant variant;
  final bool compact;
  final bool expand;
  final ValueListenable<double>? drag;

  @override
  Widget build(BuildContext context) {
    return switch (variant) {
      UiTabsVariant.segmented => UiSegmentedToggle<int>(
        size: compact ? UiSegmentedSize.sm : UiSegmentedSize.md,
        expand: expand,
        drag: drag,
        activeValue: selectedIndex,
        onChanged: onChanged,
        options: [
          for (var i = 0; i < tabs.length; i++)
            UiSegmentedOption(
              value: i,
              label: tabs[i].label,
              icon: tabs[i].icon,
            ),
        ],
      ),
      UiTabsVariant.underline => UiUnderlineTabs<int>(
        size: compact ? UiUnderlineTabsSize.sm : UiUnderlineTabsSize.md,
        fill: expand,
        drag: drag,
        activeValue: selectedIndex,
        onChanged: onChanged,
        tabs: [
          for (var i = 0; i < tabs.length; i++)
            UiUnderlineTab(
              value: i,
              label: tabs[i].label,
              count: tabs[i].count,
            ),
        ],
      ),
      UiTabsVariant.pill => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: UiSpace.s2,
          children: [
            for (var i = 0; i < tabs.length; i++)
              _UiPillTab(
                tab: tabs[i],
                selected: i == selectedIndex,
                compact: compact,
                onTap: () => onChanged(i),
              ),
          ],
        ),
      ),
    };
  }
}

class _UiPillTab extends StatelessWidget {
  const _UiPillTab({
    required this.tab,
    required this.selected,
    required this.compact,
    required this.onTap,
  });

  final UiTab tab;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final textColor = selected ? ui.accent : ui.textMuted;
    final count = tab.count;
    final icon = tab.icon;

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? ui.accent.withValues(alpha: 0.15) : ui.surface,
            border: Border.all(
              color: selected ? ui.accent.withValues(alpha: 0.3) : ui.border,
            ),
            borderRadius: UiRadius.brFull,
          ),
          child: Padding(
            padding: compact
                ? const EdgeInsets.symmetric(
                    horizontal: UiSpace.s2_5,
                    vertical: UiSpace.s1,
                  )
                : const EdgeInsets.symmetric(
                    horizontal: UiSpace.s3_5,
                    vertical: UiSpace.s1_5,
                  ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: UiSpace.s1_5,
              children: [
                if (icon != null)
                  IconTheme(
                    data: IconThemeData(color: textColor, size: UiIconSize.md),
                    child: icon,
                  ),
                Text(
                  tab.label,
                  style: context.text(
                    UiTextSize.xs,
                    weight: selected ? UiWeight.semibold : UiWeight.medium,
                    color: textColor,
                  ),
                ),
                if (count != null) UiTabCount(count: count, active: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
