import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:upfler_mobile/core/api/failure_kind.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';

import '../theme/ui.dart';

typedef FailureCast = ({String species, PetStage stage, PetAnim anim});

FailureCast failureCastOf(FailureKind kind) => switch (kind) {
  FailureKind.notFound => (
    species: 'owl',
    stage: PetStage.companion,
    anim: PetAnim.idle,
  ),
  FailureKind.broken => (
    species: 'dragon',
    stage: PetStage.baby,
    anim: PetAnim.sleeping,
  ),
  FailureKind.offline => (
    species: 'shiba',
    stage: PetStage.baby,
    anim: PetAnim.idle,
  ),
  FailureKind.couldNotLoad => (
    species: 'fox',
    stage: PetStage.baby,
    anim: PetAnim.idle,
  ),
  FailureKind.rateLimited => (
    species: 'tabby',
    stage: PetStage.baby,
    anim: PetAnim.idle,
  ),
  FailureKind.sessionExpired => (
    species: 'kitty',
    stage: PetStage.baby,
    anim: PetAnim.sleeping,
  ),
};

const _bobPeriod = Duration(milliseconds: 2400);
const _blinkEvery = Duration(milliseconds: 3200);
const _blinkFor = Duration(milliseconds: 150);
const failurePetAwakeFor = Duration(seconds: 8);

class UiFailurePet extends StatefulWidget {
  const UiFailurePet({super.key, required this.kind, this.size = 96});

  final FailureKind kind;
  final double size;

  @override
  State<UiFailurePet> createState() => _UiFailurePetState();
}

class _UiFailurePetState extends State<UiFailurePet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: _bobPeriod,
  );
  Timer? _blinkTimer;
  Timer? _openTimer;
  Timer? _restTimer;
  bool _blink = false;
  bool _allowed = false;
  bool _animating = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final allowed =
        TickerMode.valuesOf(context).enabled &&
        !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    if (allowed == _allowed) return;
    _allowed = allowed;
    if (allowed) {
      _wake();
    } else {
      _rest();
    }
  }

  void _wake() {
    if (!_allowed) return;
    _restTimer?.cancel();
    _restTimer = Timer(failurePetAwakeFor, () {
      if (mounted) setState(_rest);
    });
    if (_animating) return;
    _animating = true;
    _motion.repeat();
    _blinkTimer = Timer.periodic(_blinkEvery, (_) => _blinkOnce());
  }

  void _rest() {
    _animating = false;
    _restTimer?.cancel();
    _restTimer = null;
    _motion
      ..stop()
      ..value = 0;
    _stopBlink();
  }

  void _blinkOnce() {
    if (!mounted) return;
    setState(() => _blink = true);
    _openTimer?.cancel();
    _openTimer = Timer(_blinkFor, () {
      if (mounted) setState(() => _blink = false);
    });
  }

  void _stopBlink() {
    _blinkTimer?.cancel();
    _openTimer?.cancel();
    _blinkTimer = null;
    _openTimer = null;
    _blink = false;
  }

  @override
  void dispose() {
    _restTimer?.cancel();
    _stopBlink();
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cast = failureCastOf(widget.kind);
    final pixel = widget.size / 32;
    final ink = context.ui.textMuted;
    final faint = context.ui.border;
    final pet = PixelPet(
      speciesId: cast.species,
      stage: cast.stage,
      anim: cast.anim,
      size: widget.size,
      animate: _animating,
      eyesClosed: _blink && cast.anim == PetAnim.idle,
    );
    return Semantics(
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(_wake),
        child: SizedBox.square(
          dimension: widget.size,
          child: AnimatedBuilder(
            animation: _motion,
            child: pet,
            builder: (context, child) {
              final t = _motion.value;
              final wave = math.sin(t * 2 * math.pi);
              final bob = _animating ? -wave.roundToDouble() * pixel : 0.0;
              final tilt = widget.kind == FailureKind.notFound && _animating
                  ? wave * 0.06
                  : 0.0;
              final phase = _animating ? (t * 4).floor() % 4 : 3;
              return Stack(
                children: [
                  Transform.translate(
                    offset: Offset(0, bob),
                    child: Transform.rotate(angle: tilt, child: child),
                  ),
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _FailureGlyphPainter(
                        kind: widget.kind,
                        crown: petSprites[cast.species]![cast.stage]!.crown,
                        phase: phase,
                        ink: ink,
                        faint: faint,
                        lift: bob / pixel,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

const _question = ['.###.', '#...#', '...#.', '..#..', '.....', '..#..'];
const _drop = ['.#.', '###', '###', '.#.'];
const _dropBlue = Color(0xFF60A5FA);

final class _FailureGlyphPainter extends CustomPainter {
  const _FailureGlyphPainter({
    required this.kind,
    required this.crown,
    required this.phase,
    required this.ink,
    required this.faint,
    required this.lift,
  });

  final FailureKind kind;
  final PixelPoint crown;
  final int phase;
  final Color ink;
  final Color faint;
  final double lift;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 32, size.height / 32);
    canvas.translate(0, lift);
    switch (kind) {
      case FailureKind.notFound:
        _glyph(canvas, _question, crown.x + 3, crown.y - 7 - phase % 2, ink);
      case FailureKind.offline:
        _bars(canvas, (crown.x + 1).clamp(0, 25), crown.y - 1);
      case FailureKind.couldNotLoad:
        for (var i = 0; i < 3; i++) {
          final color = i <= phase - 1 ? ink : faint;
          _fill(
            canvas,
            (crown.x - 2).clamp(0, 27) + i * 2,
            crown.y - 3,
            1,
            1,
            color,
          );
        }
      case FailureKind.rateLimited:
        _glyph(canvas, _drop, crown.x + 3, crown.y - 2 + phase % 2, _dropBlue);
        if (phase.isOdd) {
          _glyph(canvas, _drop, crown.x + 6, crown.y + 3, _dropBlue);
        }
      case FailureKind.broken || FailureKind.sessionExpired:
        break;
    }
    canvas.restore();
  }

  void _bars(Canvas canvas, int x, int y) {
    for (var i = 0; i < 4; i++) {
      final height = i + 2;
      final lit = i < phase;
      _fill(canvas, x + i * 2, y - height, 1, height, lit ? ink : faint);
    }
  }

  void _glyph(Canvas canvas, List<String> rows, int x, int y, Color color) {
    final width = rows.first.length;
    final left = x.clamp(0, 32 - width);
    final top = y.clamp(0, 32 - rows.length);
    for (var row = 0; row < rows.length; row++) {
      for (var col = 0; col < width; col++) {
        if (rows[row][col] == '#') {
          _fill(canvas, left + col, top + row, 1, 1, color);
        }
      }
    }
  }

  void _fill(Canvas canvas, int x, int y, int w, int h, Color color) {
    final left = x.clamp(0, 31).toDouble();
    final top = y.clamp(0, 31).toDouble();
    canvas.drawRect(
      Rect.fromLTWH(left, top, w.toDouble(), h.toDouble()),
      Paint()
        ..isAntiAlias = false
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_FailureGlyphPainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.phase != phase ||
      oldDelegate.ink != ink ||
      oldDelegate.faint != faint ||
      oldDelegate.lift != lift ||
      oldDelegate.crown != crown;
}
