import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_card.dart';

class UiPanelSection extends StatelessWidget {
  const UiPanelSection({
    super.key,
    required this.heading,
    required this.children,
  });

  final String heading;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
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
        UiCard(
          size: UiCardSize.sm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s2,
            children: children,
          ),
        ),
      ],
    );
  }
}
