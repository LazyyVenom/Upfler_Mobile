import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';
import 'ui_text_style.dart';

class UiSectionCard extends StatelessWidget {
  const UiSectionCard({
    super.key,
    required this.heading,
    required this.child,
    this.count,
    this.actions = const <Widget>[],
  });

  final String heading;
  final String? count;
  final List<Widget> actions;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
        boxShadow: [
          BoxShadow(
            color: ui.scrim.withValues(alpha: 0.05),
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  heading,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (count != null) ...[
                const SizedBox(width: 8),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ui.surfaceOverlay.withValues(alpha: 0.7),
                    border: Border.all(color: ui.border.withValues(alpha: 0.8)),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    child: Text(
                      count!,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: ui.textMuted,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ],
              const Spacer(),
              ...actions,
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
