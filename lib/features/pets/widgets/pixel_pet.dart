import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_painter.dart';

final class PixelPet extends StatelessWidget {
  const PixelPet({
    required this.speciesId,
    required this.stage,
    this.mood = PetMood.content,
    this.size = 96,
    super.key,
  });

  final String speciesId;
  final PetStage stage;
  final PetMood mood;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: PixelPetPainter(
          speciesId: speciesId,
          stage: stage,
          mood: mood,
        ),
      ),
    );
  }
}
