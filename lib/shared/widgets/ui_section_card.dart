import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';

class UiSectionCard extends StatelessWidget {
  const UiSectionCard({
    super.key,
    required this.heading,
    required this.child,
    this.icon,
    this.count,
    this.actions = const <Widget>[],
  });

  final String heading;
  final FaIconData? icon;
  final String? count;
  final List<Widget> actions;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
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
          Row(
            children: [
              if (icon != null) ...[
                FaIcon(icon, size: UiIconSize.sm, color: ui.textMuted),
                const SizedBox(width: UiSpace.s2),
              ],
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
              const Spacer(),
              ...actions,
            ],
          ),
          const SizedBox(height: UiSpace.s2_5),
          child,
        ],
      ),
    );
  }
}
