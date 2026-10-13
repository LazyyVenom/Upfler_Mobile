import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';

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
  });

  final List<UiTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final UiTabsVariant variant;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final buttons = [
      for (var i = 0; i < tabs.length; i++)
        _UiTabButton(
          tab: tabs[i],
          selected: i == selectedIndex,
          variant: variant,
          compact: compact,
          onTap: () => onChanged(i),
        ),
    ];

    return switch (variant) {
      UiTabsVariant.segmented => DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surfaceRaised,
          border: Border.all(color: ui.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: buttons,
          ),
        ),
      ),
      UiTabsVariant.pill => Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: buttons,
      ),
      UiTabsVariant.underline => DecoratedBox(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: ui.border)),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: buttons,
          ),
        ),
      ),
    };
  }
}

class _UiTabButton extends StatelessWidget {
  const _UiTabButton({
    required this.tab,
    required this.selected,
    required this.variant,
    required this.compact,
    required this.onTap,
  });

  final UiTab tab;
  final bool selected;
  final UiTabsVariant variant;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final textColor = _textColor(ui);
    final labelStyle = TextStyle(
      fontSize: 12,
      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
      color: textColor,
    );

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        if (tab.icon != null)
          IconTheme(
            data: IconThemeData(color: textColor, size: 14),
            child: tab.icon!,
          ),
        Text(tab.label, style: labelStyle),
        if (tab.count != null)
          _UiTabCount(count: tab.count!, selected: selected),
      ],
    );

    final padding = compact
        ? const EdgeInsets.symmetric(horizontal: 10, vertical: 4)
        : const EdgeInsets.symmetric(horizontal: 14, vertical: 6);

    final decorated = switch (variant) {
      UiTabsVariant.segmented => DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? ui.bold : ui.surfaceRaised,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(padding: padding, child: content),
      ),
      UiTabsVariant.pill => DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? ui.accent.withValues(alpha: 0.15) : ui.surface,
          border: Border.all(
            color: selected ? ui.accent.withValues(alpha: 0.3) : ui.border,
          ),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Padding(padding: padding, child: content),
      ),
      UiTabsVariant.underline => DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 2,
              color: selected ? ui.bold : ui.surface.withValues(alpha: 0),
            ),
          ),
        ),
        child: Padding(
          padding: compact
              ? const EdgeInsets.symmetric(horizontal: 10, vertical: 6)
              : const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: content,
        ),
      ),
    };

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: decorated,
      ),
    );
  }

  Color _textColor(UiColors ui) {
    if (variant == UiTabsVariant.segmented) {
      return selected ? ui.textInverse : ui.textMuted;
    }
    if (variant == UiTabsVariant.pill) {
      return selected ? ui.accent : ui.textMuted;
    }
    return selected ? ui.text : ui.textMuted;
  }
}

class _UiTabCount extends StatelessWidget {
  const _UiTabCount({required this.count, required this.selected});

  final int count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: selected
            ? ui.accent.withValues(alpha: 0.15)
            : ui.surfaceOverlay.withValues(alpha: 0.6),
        border: Border.all(
          color: selected
              ? ui.accent.withValues(alpha: 0.3)
              : ui.border.withValues(alpha: 0.7),
        ),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          '$count',
          style: TextStyle(
            fontSize: 11,
            height: 1,
            fontWeight: FontWeight.w600,
            color: selected ? ui.accent : ui.textMuted,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}
