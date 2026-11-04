import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';
import 'ui_text.dart';

class UiSettingsItem {
  const UiSettingsItem({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.destructive = false,
  });

  final FaIconData icon;
  final String title;
  final String? trailing;
  final VoidCallback? onTap;
  final bool destructive;
}

class UiSettingsGroup extends StatelessWidget {
  const UiSettingsGroup({super.key, this.label, required this.items});

  final String? label;
  final List<UiSettingsItem> items;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              0,
              UiSpace.s4,
              UiSpace.s2,
            ),
            child: UiText(
              label!.toUpperCase(),
              size: UiTextSize.s11,
              weight: UiWeight.semibold,
              tracking: UiTracking.wider,
              color: ui.textMuted,
            ),
          ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
          decoration: BoxDecoration(
            color: ui.surface,
            borderRadius: UiRadius.brXl,
            border: Border.all(color: ui.border, width: UiBorder.width),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: UiBorder.width,
                    thickness: UiBorder.width,
                    color: ui.borderSubtle,
                  ),
                _Row(item: items[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.item});

  final UiSettingsItem item;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final color = item.destructive ? ui.danger : ui.text;
    return UiPressable(
      onTap: item.onTap,
      builder: (context, pressed) => Container(
        color: pressed ? ui.hover : null,
        height: UiSpace.s12,
        padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
        child: Row(
          spacing: UiSpace.s3,
          children: [
            SizedBox(
              width: UiSpace.s5,
              child: Center(
                child: FaIcon(
                  item.icon,
                  size: 15,
                  color: item.destructive ? ui.danger : ui.textMuted,
                ),
              ),
            ),
            Expanded(
              child: UiText(
                item.title,
                size: UiTextSize.sm,
                color: color,
                maxLines: 1,
              ),
            ),
            if (item.trailing != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 160),
                child: UiText(
                  item.trailing!,
                  size: UiTextSize.xs,
                  color: ui.textMuted,
                  maxLines: 1,
                ),
              ),
            if (item.onTap != null && !item.destructive)
              FaIcon(
                FontAwesomeIcons.chevronRight,
                size: 11,
                color: ui.textFaded,
              ),
          ],
        ),
      ),
    );
  }
}
