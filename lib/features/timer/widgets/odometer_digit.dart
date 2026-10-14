import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

const odometerDigitWidth = UiSpace.s14;
const odometerDigitHeight = UiSpace.s20;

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
          borderRadius: UiRadius.brXl2,
          border: Border.all(color: ui.border),
        ),
        child: ClipRRect(
          borderRadius: UiRadius.brXl2,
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
                              style: context.text(
                                UiTextSize.xl5,
                                weight: UiWeight.extrabold,
                                color: ui.text,
                                leading: UiLeading.none,
                                tabular: true,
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
