import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui.dart';
import 'ui_progress_ring.dart';
import 'ui_text.dart';

class UiHabitRing extends StatelessWidget {
  const UiHabitRing({
    super.key,
    required this.icon,
    required this.label,
    required this.progress,
    required this.done,
    this.onTap,
    this.onLongPress,
  });

  final FaIconData icon;
  final String label;
  final double progress;
  final bool done;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  static const double ringSize = UiSpace.s14;
  static const double width = UiSpace.s16;
  static const double _checkSize = UiSpace.s5;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final fraction = done ? 1.0 : progress.clamp(0.0, 1.0);
    final percent = (fraction * 100).round();
    return Semantics(
      button: true,
      label: done ? '$label, done' : '$label, $percent percent',
      onTap: onTap,
      onLongPress: onLongPress,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: onLongPress,
        child: SizedBox(
          width: width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: UiSpace.s1_5,
            children: [
              SizedBox.square(
                dimension: ringSize,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    UiProgressRing(
                      value: fraction,
                      max: 1,
                      size: ringSize,
                      child: FaIcon(
                        icon,
                        size: UiIconSize.xl,
                        color: done || fraction > 0 ? ui.accent : ui.textMuted,
                      ),
                    ),
                    if (done)
                      Positioned(
                        right: -UiSpace.s0_5,
                        bottom: -UiSpace.s0_5,
                        child: Container(
                          width: _checkSize,
                          height: _checkSize,
                          decoration: BoxDecoration(
                            color: ui.accent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ui.base,
                              width: UiBorder.thick,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: FaIcon(
                            FontAwesomeIcons.check,
                            size: UiIconSize.micro,
                            color: ui.accentContrast,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              UiText(
                label,
                size: UiTextSize.s11,
                weight: UiWeight.medium,
                color: done ? ui.textMuted : ui.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                align: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
