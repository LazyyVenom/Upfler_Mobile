import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';

const double _hitInset = (UiSpace.s8 - UiSpace.s3_5) / 2;

class UiAccentPicker extends ConsumerWidget {
  const UiAccentPicker({super.key, this.onChanged});

  final ValueChanged<AccentId>? onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(themeControllerProvider.select((s) => s.accent));
    final brightness = Theme.of(context).brightness;
    final shadeName = brightness == Brightness.dark ? 'Dark' : 'Light';

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: 'Account accent colour',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: UiSpace.s1_5,
        children: [
          for (final id in AccentId.values)
            _UiAccentDot(
              label: id.label,
              color: id.shade(brightness).value,
              selected: id == selected,
              tooltip: '${id.label} ($shadeName shade)',
              onTap: () {
                ref.read(themeControllerProvider.notifier).setAccent(id);
                onChanged?.call(id);
              },
            ),
        ],
      ),
    );
  }
}

class _UiAccentDot extends StatelessWidget {
  const _UiAccentDot({
    required this.label,
    required this.color,
    required this.selected,
    required this.tooltip,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: label,
      child: Tooltip(
        message: tooltip,
        child: SizedBox.square(
          dimension: UiSpace.s3_5,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: -_hitInset,
                top: -_hitInset,
                right: -_hitInset,
                bottom: -_hitInset,
                child: UiPressable(
                  onTap: onTap,
                  builder: (context, pressed) => Center(
                    child: AnimatedScale(
                      scale: selected ? 1.1 : 1,
                      duration: UiMotion.fast,
                      curve: UiMotion.curve,
                      child: AnimatedOpacity(
                        opacity: selected || pressed ? 1 : 0.85,
                        duration: UiMotion.fast,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(
                                    color: ui.text,
                                    width: UiSpace.s0_5,
                                  )
                                : null,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(selected ? 1.5 : 0),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selected ? ui.surface : null,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(selected ? 1.5 : 0),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: color,
                                  ),
                                  child: const SizedBox.square(
                                    dimension: UiSpace.s3_5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
