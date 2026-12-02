import 'package:flutter/foundation.dart';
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
    this.drag,
  });

  final List<UiSegmentedOption<T>> options;
  final T activeValue;
  final ValueChanged<T>? onChanged;
  final UiSegmentedSize size;
  final bool expand;
  final ValueListenable<double>? drag;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final spec = _UiSegmentedSpec.of(size);

    return LayoutBuilder(
      builder: (context, constraints) {
        final fill = expand && constraints.hasBoundedWidth;
        final decoration = BoxDecoration(
          color: ui.surfaceRaised,
          borderRadius: UiRadius.brXl,
          border: Border.all(color: ui.border),
        );
        if (fill) {
          return DecoratedBox(
            decoration: decoration,
            child: Padding(
              padding: const EdgeInsets.all(UiSpace.s1),
              child: _slidingRow(spec),
            ),
          );
        }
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
          decoration: decoration,
          child: Padding(
            padding: const EdgeInsets.all(UiSpace.s1),
            child: FittedBox(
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

  Widget _slidingRow(_UiSegmentedSpec spec) {
    final activeIndex = options
        .indexWhere((option) => option.value == activeValue)
        .clamp(0, options.length - 1);
    Widget build(double target) => UiSlidingIndicator(
      target: target,
      builder: (context, position) => _UiSegmentTrack(
        options: options,
        position: position,
        spec: spec,
        onChanged: onChanged,
      ),
    );
    final drag = this.drag;
    if (drag == null) return build(activeIndex.toDouble());
    return ValueListenableBuilder<double>(
      valueListenable: drag,
      builder: (context, value, _) =>
          build((activeIndex + value).clamp(0, options.length - 1).toDouble()),
    );
  }
}

class UiSlidingIndicator extends StatelessWidget {
  const UiSlidingIndicator({
    super.key,
    required this.target,
    required this.builder,
  });

  final double target;
  final Widget Function(BuildContext context, double position) builder;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: target),
      duration: UiMotion.fast,
      curve: Curves.easeOut,
      builder: (context, position, _) => builder(context, position),
    );
  }
}

class _UiSegmentTrack<T> extends StatelessWidget {
  const _UiSegmentTrack({
    required this.options,
    required this.position,
    required this.spec,
    required this.onChanged,
  });

  final List<UiSegmentedOption<T>> options;
  final double position;
  final _UiSegmentedSpec spec;
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final count = options.length;
    final selected = position.round();
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - UiSpace.s1 * (count - 1)) / count;
        return Stack(
          children: [
            Positioned(
              top: 0,
              bottom: 0,
              left: position * (width + UiSpace.s1),
              width: width,
              child: DecoratedBox(
                key: const ValueKey('ui-segmented-thumb'),
                decoration: BoxDecoration(
                  color: ui.bold,
                  borderRadius: UiRadius.brLg,
                  boxShadow: UiShadow.xs,
                ),
              ),
            ),
            Row(
              spacing: UiSpace.s1,
              children: [
                for (var i = 0; i < count; i++)
                  Expanded(
                    child: _UiSegment(
                      option: options[i],
                      active: i == selected,
                      spec: spec,
                      paintThumb: false,
                      foreground: Color.lerp(
                        ui.textInverse,
                        ui.textMuted,
                        (position - i).abs().clamp(0.0, 1.0),
                      ),
                      onTap: onChanged == null
                          ? null
                          : () => onChanged!(options[i].value),
                    ),
                  ),
              ],
            ),
          ],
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
    this.paintThumb = true,
    this.foreground,
  });

  final UiSegmentedOption<T> option;
  final bool active;
  final _UiSegmentedSpec spec;
  final VoidCallback? onTap;
  final bool paintThumb;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final foreground =
        this.foreground ?? (active ? ui.textInverse : ui.textMuted);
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
            color: active && paintThumb ? ui.bold : null,
            borderRadius: UiRadius.brLg,
            boxShadow: active && paintThumb ? UiShadow.xs : null,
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
