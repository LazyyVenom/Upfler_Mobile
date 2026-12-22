import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_card.dart';

class UiSectionCard extends StatelessWidget {
  const UiSectionCard({
    super.key,
    this.heading,
    required this.child,
    this.icon,
    this.count,
    this.actions = const <Widget>[],
  }) : _captioned = false;

  const UiSectionCard._captioned({
    super.key,
    required String this.heading,
    required this.child,
  }) : icon = null,
       count = null,
       actions = const <Widget>[],
       _captioned = true;

  factory UiSectionCard.caption({
    Key? key,
    required String heading,
    required List<Widget> children,
  }) {
    return UiSectionCard._captioned(
      key: key,
      heading: heading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2,
        children: children,
      ),
    );
  }

  final String? heading;
  final FaIconData? icon;
  final String? count;
  final List<Widget> actions;
  final Widget child;
  final bool _captioned;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    if (_captioned) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2_5,
        children: [
          Text(
            heading!.toUpperCase(),
            style: context.text(
              UiTextSize.xs,
              weight: UiWeight.extrabold,
              color: ui.textHeading,
              tracking: UiTracking.wider,
            ),
          ),
          UiCard(size: UiCardSize.sm, child: child),
        ],
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UiSpace.s3_5),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border, width: UiBorder.width),
        boxShadow: UiShadow.xs2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (heading != null) ...[
            _header(context, heading!),
            const SizedBox(height: UiSpace.s2_5),
          ],
          child,
        ],
      ),
    );
  }

  Widget _header(BuildContext context, String heading) {
    final ui = context.ui;
    return Row(
      children: [
        if (icon != null) ...[
          FaIcon(icon, size: UiIconSize.sm, color: ui.textMuted),
          const SizedBox(width: UiSpace.s2),
        ],
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  heading,
                  style: context.text(
                    UiTextSize.sm,
                    weight: UiWeight.semibold,
                    color: ui.textHeading,
                    tracking: UiTracking.tight,
                  ),
                ),
              ),
              if (count != null) ...[
                const SizedBox(width: UiSpace.s2),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ui.surfaceOverlay.withValues(alpha: 0.7),
                    border: Border.all(
                      color: ui.border.withValues(alpha: 0.8),
                      width: UiBorder.width,
                    ),
                    borderRadius: UiRadius.brFull,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: UiSpace.s1_5,
                      vertical: UiSpace.s0_5,
                    ),
                    child: Text(
                      count!,
                      style: context.text(
                        UiTextSize.s11,
                        weight: UiWeight.semibold,
                        color: ui.textMuted,
                        tabular: true,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        ...actions,
      ],
    );
  }
}
