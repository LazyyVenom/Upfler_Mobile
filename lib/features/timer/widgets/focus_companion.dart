import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class FocusCompanion extends StatelessWidget {
  const FocusCompanion({required this.pet, required this.running, super.key});

  final Pet pet;
  final bool running;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      key: const Key('focus-companion'),
      mainAxisSize: MainAxisSize.min,
      spacing: UiSpace.s1,
      children: [
        PixelPet(
          speciesId: pet.speciesId,
          stage: petStageForLevel(pet.level),
          mood: running ? PetMood.sleepy : PetMood.content,
          size: 64,
        ),
        UiText(
          running
              ? '${pet.nickname} is resting while you focus'
              : '${pet.nickname} is ready when you are',
          size: UiTextSize.xs,
          weight: UiWeight.medium,
          color: ui.textMuted,
          align: TextAlign.center,
        ),
      ],
    );
  }
}
