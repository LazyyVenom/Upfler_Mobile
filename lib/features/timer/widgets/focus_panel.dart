import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class FocusPanel extends StatelessWidget {
  const FocusPanel({
    super.key,
    required this.heading,
    required this.child,
    this.count,
  });

  final String heading;
  final String? count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  heading,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (count != null)
                Text(
                  count!,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}
