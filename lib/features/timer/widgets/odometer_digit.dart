import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

const odometerDigitWidth = 56.0;
const odometerDigitHeight = 80.0;

class OdometerDigit extends StatelessWidget {
  const OdometerDigit({super.key, required this.digit});

  final int digit;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return SizedBox(
      width: odometerDigitWidth,
      height: odometerDigitHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: ui.border),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: AnimatedSlide(
                  offset: Offset(0, -digit / 10),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  child: Column(
                    children: [
                      for (var value = 0; value < 10; value++)
                        SizedBox(
                          height: odometerDigitHeight,
                          width: odometerDigitWidth,
                          child: Center(
                            child: Text(
                              '$value',
                              style: TextStyle(
                                fontSize: 44,
                                fontWeight: FontWeight.w800,
                                height: 1,
                                color: ui.text,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: odometerDigitHeight / 2,
                child: Container(height: 1, color: ui.borderSubtle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
