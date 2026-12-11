import 'dart:async';

import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_stopwatch_state.dart';
import 'package:upfler_mobile/features/timer/models/focus_timer_state.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

enum FocusPetStatus { idle, running, paused, complete }

FocusPetStatus focusPetStatusForTimer(FocusTimerState timer) {
  if (timer.isRunning) {
    return timer.mode == FocusMode.focus
        ? FocusPetStatus.running
        : FocusPetStatus.idle;
  }
  if (timer.lastCompletedAt != null) {
    return FocusPetStatus.complete;
  }
  return timer.sessionStartedAt != null
      ? FocusPetStatus.paused
      : FocusPetStatus.idle;
}

FocusPetStatus focusPetStatusForStopwatch(FocusStopwatchState watch) {
  if (watch.isRunning) {
    return FocusPetStatus.running;
  }
  return watch.elapsedSeconds > 0 ? FocusPetStatus.paused : FocusPetStatus.idle;
}

const _workStep = Duration(milliseconds: 400);
const _celebrateFor = Duration(milliseconds: 4500);
const _bobPattern = [0.0, -1.0, -1.0, 0.0];

class FocusPet extends StatefulWidget {
  const FocusPet({
    required this.pet,
    required this.status,
    this.size = 64,
    super.key,
  });

  final Pet pet;
  final FocusPetStatus status;
  final double size;

  @override
  State<FocusPet> createState() => _FocusPetState();
}

class _FocusPetState extends State<FocusPet> {
  Timer? _workTimer;
  Timer? _celebrateTimer;
  int _step = 0;
  bool _celebrating = false;
  bool _animating = false;

  @override
  void initState() {
    super.initState();
    _celebrating = widget.status == FocusPetStatus.complete;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animating =
        TickerMode.valuesOf(context).enabled &&
        !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    if (animating != _animating) {
      _animating = animating;
      _sync();
    }
  }

  @override
  void didUpdateWidget(FocusPet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status != widget.status) {
      _celebrating = widget.status == FocusPetStatus.complete;
      _sync();
    }
  }

  @override
  void dispose() {
    _workTimer?.cancel();
    _celebrateTimer?.cancel();
    super.dispose();
  }

  void _sync() {
    _workTimer?.cancel();
    _workTimer = null;
    _celebrateTimer?.cancel();
    _celebrateTimer = null;
    _step = 0;
    if (!_animating) {
      return;
    }
    if (widget.status == FocusPetStatus.running) {
      _workTimer = Timer.periodic(_workStep, (_) {
        setState(() => _step = (_step + 1) % _bobPattern.length);
      });
    }
    if (_celebrating) {
      _celebrateTimer = Timer(_celebrateFor, () {
        setState(() => _celebrating = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;
    final status = widget.status;
    final size = widget.size;
    final mood = calculatePetMood(pet, DateTime.now());
    final awakeMood = mood == PetMood.sleepy ? PetMood.content : mood;
    final anim = switch (status) {
      FocusPetStatus.paused => PetAnim.sleeping,
      FocusPetStatus.complete when _celebrating => PetAnim.happy,
      _ => PetAnim.idle,
    };
    final working = status == FocusPetStatus.running;
    final showLaptop = working || status == FocusPetStatus.idle;
    final pixel = size / 32;
    return Semantics(
      image: true,
      label: pet.nickname,
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Transform.translate(
                key: const Key('focus-pet-body'),
                offset: Offset(
                  showLaptop ? -size * 0.2 : 0,
                  working ? _bobPattern[_step] * pixel : 0,
                ),
                child: Transform.scale(
                  scale: showLaptop ? 0.9 : 1,
                  child: PixelPet(
                    speciesId: pet.speciesId,
                    stage: petStageForLevel(pet.level),
                    mood: status == FocusPetStatus.paused
                        ? PetMood.sleepy
                        : awakeMood,
                    anim: anim,
                    size: size,
                  ),
                ),
              ),
            ),
            if (showLaptop)
              Positioned(
                right: 0,
                bottom: size * 0.04,
                child: FocusLaptop(
                  key: const Key('focus-pet-laptop'),
                  width: size * 0.4,
                  cursorOn: !working || _step.isEven,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class FocusLaptop extends StatelessWidget {
  const FocusLaptop({required this.width, required this.cursorOn, super.key});

  final double width;
  final bool cursorOn;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return CustomPaint(
      size: Size(width, width * 10 / 16),
      painter: _LaptopPainter(
        frame: ui.borderBold,
        screen: ui.surfaceInset,
        line: ui.textMuted,
        cursor: cursorOn ? ui.text : ui.surfaceInset,
        hinge: ui.textFaded,
      ),
    );
  }
}

class _LaptopPainter extends CustomPainter {
  const _LaptopPainter({
    required this.frame,
    required this.screen,
    required this.line,
    required this.cursor,
    required this.hinge,
  });

  final Color frame;
  final Color screen;
  final Color line;
  final Color cursor;
  final Color hinge;

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.width / 16;
    void cell(double x, double y, double w, double h, Color color) {
      canvas.drawRect(
        Rect.fromLTWH(x * unit, y * unit, w * unit, h * unit),
        Paint()
          ..color = color
          ..isAntiAlias = false,
      );
    }

    cell(2, 0, 12, 7, frame);
    cell(3, 1, 10, 5, screen);
    cell(4, 2, 6, 1, line);
    cell(4, 4, 3, 1, line);
    cell(8, 4, 1, 1, cursor);
    cell(0, 7, 16, 2, frame);
    cell(6, 7, 4, 1, hinge);
  }

  @override
  bool shouldRepaint(_LaptopPainter oldDelegate) =>
      oldDelegate.frame != frame ||
      oldDelegate.screen != screen ||
      oldDelegate.line != line ||
      oldDelegate.cursor != cursor ||
      oldDelegate.hinge != hinge;
}
