import 'package:flutter/material.dart';

import '../theme/ui.dart';

enum UiSegmentedSize { sm, md }

class UiSegmentedOption<T> {
  const UiSegmentedOption({
    required this.value,
    required this.label,
    this.icon,
  });

  final T value;
  final String label;
  final Widget? icon;
}

class UiSegmentedToggle<T> extends StatelessWidget {
  const UiSegmentedToggle({
    super.key,
    required this.options,
    required this.activeValue,
    this.onChanged,
    this.size = UiSegmentedSize.md,
    this.expand = true,
  });

  final List<UiSegmentedOption<T>> options;
  final T activeValue;
  final ValueChanged<T>? onChanged;
  final UiSegmentedSize size;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiSegmentedSpec.of(size);

    return LayoutBuilder(
      builder: (context, constraints) {
        final fill = expand && constraints.hasBoundedWidth;
        final segments = [
          for (final option in options)
            _UiSegment(
              option: option,
              active: option.value == activeValue,
              spec: spec,
              onTap: onChanged == null ? null : () => onChanged!(option.value),
            ),
        ];
        return DecoratedBox(
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            borderRadius: UiRadius.brXl,
            border: Border.all(color: ui.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(UiSpace.s1),
            child: fill
                ? Row(
                    spacing: UiSpace.s1,
                    children: [
                      for (final segment in segments) Expanded(child: segment),
                    ],
                  )
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: UiSpace.s1,
                      children: segments,
                    ),
                  ),
          ),
        );
      },
    );
  }
}

class _UiSegment<T> extends StatelessWidget {
  const _UiSegment({
    required this.option,
    required this.active,
    required this.spec,
    required this.onTap,
  });

  final UiSegmentedOption<T> option;
  final bool active;
  final _UiSegmentedSpec spec;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final foreground = active ? ui.textInverse : ui.textMuted;
    final icon = option.icon;

    return Semantics(
      button: true,
      selected: active,
      enabled: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: UiMotion.fast,
          curve: UiMotion.curve,
          padding: EdgeInsets.symmetric(
            horizontal: spec.paddingX,
            vertical: spec.paddingY,
          ),
          decoration: BoxDecoration(
            color: active ? ui.bold : null,
            borderRadius: UiRadius.brLg,
            boxShadow: active ? UiShadow.xs : null,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: UiSpace.s1_5,
              children: [
                if (icon != null)
                  IconTheme(
                    data: IconThemeData(color: foreground),
                    child: icon,
                  ),
                Text(
                  option.label,
                  style: context.text(
                    UiTextSize.xs,
                    weight: UiWeight.semibold,
                    color: foreground,
                  ),
                  maxLines: 1,
                  softWrap: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UiSegmentedSpec {
  const _UiSegmentedSpec({required this.paddingX, required this.paddingY});

  final double paddingX;
  final double paddingY;

  static _UiSegmentedSpec of(UiSegmentedSize size) {
    return switch (size) {
      UiSegmentedSize.sm => const _UiSegmentedSpec(
        paddingX: UiSpace.s2_5,
        paddingY: UiSpace.s1,
      ),
      UiSegmentedSize.md => const _UiSegmentedSpec(
        paddingX: UiSpace.s3_5,
        paddingY: UiSpace.s1_5,
      ),
    };
  }
}
