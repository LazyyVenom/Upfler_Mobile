import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';
import 'ui_text.dart';

const double _menuMinWidth = 128;

class UiMenuItem {
  const UiMenuItem({
    required this.label,
    this.icon,
    this.onSelected,
    this.destructive = false,
    this.disabled = false,
  });

  final String label;
  final Widget? icon;
  final VoidCallback? onSelected;
  final bool destructive;
  final bool disabled;
}

Future<void> showUiMenu(
  BuildContext context, {
  required List<UiMenuItem> items,
}) {
  final ui = context.ui;
  final anchor = context.findRenderObject() as RenderBox?;
  final anchorRect = anchor == null
      ? Offset.zero & Size.zero
      : anchor.localToGlobal(Offset.zero) & anchor.size;
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss menu',
    barrierColor: ui.scrim.withValues(alpha: 0),
    transitionDuration: UiMotion.fast,
    pageBuilder: (routeContext, animation, secondaryAnimation) =>
        _UiMenuPanel(anchor: anchorRect, items: items),
    transitionBuilder: (routeContext, animation, secondaryAnimation, child) =>
        FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: UiMotion.curve),
          child: child,
        ),
  );
}

class _UiMenuPanel extends StatelessWidget {
  const _UiMenuPanel({required this.anchor, required this.items});

  final Rect anchor;
  final List<UiMenuItem> items;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context).pop(),
          ),
        ),
        CustomSingleChildLayout(
          delegate: _UiMenuLayout(anchor: anchor),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: _menuMinWidth),
            child: IntrinsicWidth(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: ui.surface,
                  borderRadius: UiRadius.brXl,
                  border: Border.all(color: ui.border, width: UiBorder.width),
                  boxShadow: UiShadow.md,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(UiSpace.s1),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: UiSpace.s0_5,
                    children: [
                      for (final item in items)
                        UiMenuRow(
                          label: item.label,
                          icon: item.icon,
                          destructive: item.destructive,
                          disabled: item.disabled,
                          onTap: () {
                            Navigator.of(context).pop();
                            item.onSelected?.call();
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _UiMenuLayout extends SingleChildLayoutDelegate {
  const _UiMenuLayout({required this.anchor});

  final Rect anchor;

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final below = anchor.bottom + UiSpace.s1;
    final fitsBelow = below + childSize.height <= size.height - UiSpace.s4;
    final top = fitsBelow
        ? below
        : math.max(UiSpace.s4, anchor.top - UiSpace.s1 - childSize.height);
    final maxLeft = math.max(0.0, size.width - childSize.width);
    final left = math.min(anchor.right - childSize.width, maxLeft);
    return Offset(math.max(0.0, left), top);
  }

  @override
  bool shouldRelayout(_UiMenuLayout oldDelegate) =>
      oldDelegate.anchor != anchor;
}

class UiMenuRow extends StatelessWidget {
  const UiMenuRow({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.destructive = false,
    this.disabled = false,
  });

  final String label;
  final Widget? icon;
  final VoidCallback? onTap;
  final bool destructive;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final enabled = onTap != null && !disabled;
    final foreground = destructive ? ui.danger : ui.text;
    final pressedColor = destructive
        ? ui.danger.withValues(alpha: 0.1)
        : ui.hover;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: UiPressable(
        onTap: enabled ? onTap : null,
        builder: (context, pressed) => Opacity(
          opacity: enabled ? 1 : 0.4,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: pressed ? pressedColor : null,
              borderRadius: UiRadius.brLg,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s2_5,
                vertical: UiSpace.s1_5,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: UiSpace.s2,
                children: [
                  if (icon != null)
                    IconTheme(
                      data: IconThemeData(
                        color: destructive ? ui.danger : ui.textMuted,
                        size: UiIconSize.sm,
                      ),
                      child: icon!,
                    ),
                  UiText(
                    label,
                    size: UiTextSize.xs,
                    weight: UiWeight.medium,
                    color: foreground,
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
