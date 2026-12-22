import 'package:flutter/material.dart';

import '../theme/ui.dart';

class UiDivider extends StatelessWidget {
  const UiDivider({super.key, this.inset = false});

  final bool inset;

  @override
  Widget build(BuildContext context) {
    final color = context.ui.border;
    final indent = inset ? UiSpace.s4 : 0.0;
    return Container(
      height: UiBorder.width,
      margin: EdgeInsets.symmetric(horizontal: indent),
      color: color,
    );
  }
}
