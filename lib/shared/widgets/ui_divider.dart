import 'package:flutter/material.dart';

import '../theme/ui.dart';

enum UiDividerAxis { horizontal, vertical }

class UiDivider extends StatelessWidget {
  const UiDivider({
    super.key,
    this.axis = UiDividerAxis.horizontal,
    this.inset = false,
  });

  final UiDividerAxis axis;
  final bool inset;

  @override
  Widget build(BuildContext context) {
    final color = context.ui.border;
    final indent = inset ? UiSpace.s4 : 0.0;
    if (axis == UiDividerAxis.vertical) {
      return Container(
        width: UiBorder.width,
        margin: EdgeInsets.symmetric(vertical: indent),
        color: color,
      );
    }
    return Container(
      height: UiBorder.width,
      margin: EdgeInsets.symmetric(horizontal: indent),
      color: color,
    );
  }
}
