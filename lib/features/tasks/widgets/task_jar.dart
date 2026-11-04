import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_jar_collection.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _jarCapacity = 50;

double _piecewise(double t, List<double> stops, List<double> values) {
  for (var i = 0; i < stops.length - 1; i++) {
    if (t <= stops[i + 1]) {
      final span = stops[i + 1] - stops[i];
      return values[i] + (values[i + 1] - values[i]) * ((t - stops[i]) / span);
    }
  }
  return values.last;
}

const _dropStops = [0.0, 0.5, 0.75, 1.0];
const _jiggleStops = [0.0, 0.25, 0.5, 0.75, 1.0];

class TaskJar extends ConsumerStatefulWidget {
  const TaskJar({super.key, this.heading = 'Task Jar'});

  final String heading;

  @override
  ConsumerState<TaskJar> createState() => _TaskJarState();
}

class _TaskJarState extends ConsumerState<TaskJar>
    with TickerProviderStateMixin {
  late final AnimationController _dropController;
  late final AnimationController _jiggleController;
  final List<Timer> _timers = [];
  int? _prevTotal;
  int _displayTotal = 0;
  bool _sealingPause = false;
  bool _dropping = false;
  bool _highlighted = false;

  @override
  void initState() {
    super.initState();
    _dropController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _jiggleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    final completed = ref.read(tasksProvider).completedTotal;
    _prevTotal = completed;
    _displayTotal = completed ?? 0;
  }

  @override
  void dispose() {
    _cancelTimers();
    _dropController.dispose();
    _jiggleController.dispose();
    super.dispose();
  }

  void _cancelTimers() {
    for (final timer in _timers) {
      timer.cancel();
    }
    _timers.clear();
  }

  void _schedule(Duration delay, VoidCallback action) {
    _timers.add(
      Timer(delay, () {
        if (mounted) {
          setState(action);
        }
      }),
    );
  }

  void _onTotalChanged(int? completed) {
    final prev = _prevTotal;
    _cancelTimers();
    final total = completed ?? 0;
    if (prev == null) {
      _prevTotal = completed;
      setState(() => _displayTotal = total);
      return;
    }
    if (total > prev) {
      final oldJars = prev ~/ _jarCapacity;
      final newJars = total ~/ _jarCapacity;
      final sealing = newJars > oldJars;
      setState(() {
        _dropping = true;
        _sealingPause = sealing;
        _displayTotal = sealing ? oldJars * _jarCapacity + _jarCapacity : total;
      });
      _dropController.forward(from: 0);
      _jiggleController.forward(from: 0);
      _schedule(const Duration(milliseconds: 700), () {
        _dropping = false;
      });
      if (sealing) {
        _schedule(const Duration(milliseconds: 750), () {
          _displayTotal = total;
          _sealingPause = false;
          _highlighted = true;
        });
        _schedule(const Duration(milliseconds: 2200), () {
          _highlighted = false;
        });
      }
    } else if (total < prev) {
      setState(() {
        _sealingPause = false;
        _displayTotal = total;
      });
    }
    _prevTotal = total;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int?>(
      tasksProvider.select((s) => s.completedTotal),
      (_, next) => _onTotalChanged(next),
    );
    final ui = context.ui;
    final totalCompleted =
        ref.watch(tasksProvider.select((s) => s.completedTotal)) ?? 0;
    final completedJars = _displayTotal ~/ _jarCapacity;
    final currentJarNumber = _sealingPause ? completedJars : completedJars + 1;
    final tasksInJar = _sealingPause
        ? _jarCapacity
        : _displayTotal % _jarCapacity;
    final fillPercent = (tasksInJar / _jarCapacity * 100).round();
    final collectionCount = _sealingPause ? completedJars - 1 : completedJars;

    return UiSectionCard(
      heading: widget.heading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            children: [
              UiBadge(
                label: 'Jar #$currentJarNumber Active',
                variant: UiBadgeVariant.accentSubtle,
                size: UiBadgeSize.md,
              ),
              const Spacer(),
              UiPressable(
                onTap: () => showTaskJarCollection(
                  context,
                  completedJars: completedJars,
                  totalCompleted: totalCompleted,
                ),
                builder: (context, pressed) => Row(
                  spacing: 6,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.layerGroup,
                      size: UiIconSize.sm,
                      color: _highlighted ? ui.accent : ui.textMuted,
                    ),
                    TweenAnimationBuilder<Color?>(
                      tween: ColorTween(
                        end: _highlighted ? ui.accent : ui.textMuted,
                      ),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, color, _) => UiText(
                        'Collection ($collectionCount)',
                        size: UiTextSize.s11,
                        weight: UiWeight.semibold,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Center(
            child: SizedBox(
              width: UiSpace.s28,
              height: UiSpace.s31,
              child: _JarBody(
                dropController: _dropController,
                jiggleController: _jiggleController,
                dropping: _dropping,
                tasksInJar: tasksInJar,
                fillPercent: fillPercent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JarBody extends StatelessWidget {
  const _JarBody({
    required this.dropController,
    required this.jiggleController,
    required this.dropping,
    required this.tasksInJar,
    required this.fillPercent,
  });

  final AnimationController dropController;
  final AnimationController jiggleController;
  final bool dropping;
  final int tasksInJar;
  final int fillPercent;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final fill = (fillPercent < 6 ? 6 : fillPercent) / 100;

    final jar = AnimatedBuilder(
      animation: jiggleController,
      builder: (context, child) {
        final t = jiggleController.value;
        final angle =
            _piecewise(t, _jiggleStops, [0, -2, 2, -1, 0]) * math.pi / 180;
        final scale = _piecewise(t, _jiggleStops, [1, 1.02, 1.02, 1.01, 1]);
        return Transform.rotate(
          angle: angle,
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          const _Lid(width: 96, height: 6, radius: UiRadius.full),
          const _Lid(width: 80, height: 8, radius: UiRadius.base),
          Container(
            width: UiSpace.s28,
            height: 104,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: ui.surface,
              border: Border.all(color: ui.border, width: UiBorder.thick),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(UiRadius.md),
                bottom: Radius.circular(UiRadius.xl2),
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(end: fill),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, value, _) => FractionallySizedBox(
                        widthFactor: 1,
                        heightFactor: value,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: ui.accent.withValues(alpha: 0.2),
                            border: Border(
                              top: BorderSide(
                                color: ui.accent.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          UiText(
                            '$tasksInJar',
                            size: UiTextSize.base,
                            weight: UiWeight.bold,
                          ),
                          UiText(
                            '/$_jarCapacity',
                            size: UiTextSize.s11,
                            weight: UiWeight.semibold,
                            color: ui.textMuted,
                          ),
                        ],
                      ),
                      UiText(
                        '$fillPercent%',
                        size: UiTextSize.s9,
                        weight: UiWeight.semibold,
                        color: ui.textMuted,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const _Lid(width: 88, height: 2, radius: UiRadius.full),
        ],
      ),
    );

    return AnimatedBuilder(
      animation: dropController,
      builder: (context, child) {
        final t = dropController.value;
        final dy = _piecewise(t, _dropStops, [-90, 4, -2, 0]);
        final scale = _piecewise(t, _dropStops, [0.3, 1.15, 0.95, 1]);
        final opacity = _piecewise(t, _dropStops, [0, 1, 1, 1]);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            child!,
            if (dropping)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Opacity(
                    opacity: opacity.clamp(0, 1),
                    child: Transform.translate(
                      offset: Offset(0, dy),
                      child: Transform.scale(
                        scale: scale,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: ui.accent,
                            shape: BoxShape.circle,
                            border: Border.all(color: ui.surface),
                          ),
                          child: const SizedBox(
                            width: UiSpace.s3_5,
                            height: UiSpace.s3_5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
      child: Align(alignment: Alignment.bottomCenter, child: jar),
    );
  }
}

class _Lid extends StatelessWidget {
  const _Lid({required this.width, required this.height, required this.radius});

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: ui.surface,
        border: Border.all(color: ui.border, width: UiBorder.thick),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
