import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_card.dart';

enum UiSectionTone { neutral, danger }

class UiSectionCard extends StatelessWidget {
  const UiSectionCard({
    super.key,
    required this.heading,
    required this.child,
    this.icon,
    this.count,
    this.actions = const <Widget>[],
    this.tone = UiSectionTone.neutral,
  }) : _captioned = false;

  const UiSectionCard._captioned({
    super.key,
    required this.heading,
    required this.child,
  }) : icon = null,
       count = null,
       actions = const <Widget>[],
       tone = UiSectionTone.neutral,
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

  final String heading;
  final FaIconData? icon;
  final String? count;
  final List<Widget> actions;
  final Widget child;
  final UiSectionTone tone;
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
            heading.toUpperCase(),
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
    final danger = tone == UiSectionTone.danger;
    final tint = danger ? ui.danger : ui.textMuted;
    final headingColor = danger ? ui.danger : ui.textHeading;
    final headingStyle = context.text(
      danger ? UiTextSize.base : UiTextSize.sm,
      weight: UiWeight.semibold,
      color: headingColor,
      tracking: UiTracking.tight,
    );
    final header = Row(
      children: [
        if (icon != null) ...[
          FaIcon(
            icon,
            size: danger ? UiIconSize.lg : UiIconSize.sm,
            color: tint,
          ),
          const SizedBox(width: UiSpace.s2),
        ],
        Expanded(
          child: Row(
            children: [
              Flexible(child: Text(heading, style: headingStyle)),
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

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(danger ? UiSpace.s5 : UiSpace.s3_5),
      decoration: BoxDecoration(
        color: danger ? ui.danger.withValues(alpha: 0.05) : ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(
          color: danger ? ui.danger.withValues(alpha: 0.3) : ui.border,
          width: UiBorder.width,
        ),
        boxShadow: UiShadow.xs2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (danger)
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: ui.danger.withValues(alpha: 0.2),
                    width: UiBorder.width,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: UiSpace.s3),
                child: header,
              ),
            )
          else
            header,
          SizedBox(height: danger ? UiSpace.s4 : UiSpace.s2_5),
          child,
        ],
      ),
    );
  }
}
