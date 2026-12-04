import 'dart:async';

import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_painter.dart';

final class PixelPet extends StatefulWidget {
  const PixelPet({
    required this.speciesId,
    required this.stage,
    this.mood = PetMood.content,
    this.anim = PetAnim.idle,
    this.size = 96,
    this.animate = true,
    this.eyesClosed = false,
    super.key,
  });

  final String speciesId;
  final PetStage stage;
  final PetMood mood;
  final PetAnim anim;
  final double size;
  final bool animate;
  final bool eyesClosed;

  @override
  State<PixelPet> createState() => _PixelPetState();
}

final class _PixelPetState extends State<PixelPet> {
  Timer? _timer;
  int _frame = 0;
  bool _animating = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimating();
  }

  @override
  void didUpdateWidget(PixelPet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.anim != widget.anim) {
      _frame = 0;
      _restart();
    } else if (oldWidget.animate != widget.animate) {
      _syncAnimating();
    }
  }

  void _syncAnimating() {
    final animating =
        widget.animate &&
        TickerMode.valuesOf(context).enabled &&
        !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    if (animating != _animating) {
      _animating = animating;
      _restart();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _restart() {
    _timer?.cancel();
    _timer = null;
    if (!_animating) {
      _frame = 0;
      return;
    }
    final frames = widget.anim.frameCount;
    _timer = Timer.periodic(widget.anim.frameDuration, (_) {
      setState(() => _frame = (_frame + 1) % frames);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: widget.size,
        child: CustomPaint(
          painter: PixelPetPainter(
            speciesId: widget.speciesId,
            stage: widget.stage,
            mood: widget.mood,
            anim: widget.anim,
            frame: _frame,
            eyesClosed: widget.eyesClosed,
          ),
        ),
      ),
    );
  }
}
