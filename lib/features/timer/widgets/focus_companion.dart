import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_pet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class FocusCompanion extends StatelessWidget {
  const FocusCompanion({required this.pet, required this.status, super.key});

  final Pet pet;
  final FocusPetStatus status;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final name = pet.nickname;
    return Column(
      key: const Key('focus-companion'),
      mainAxisSize: MainAxisSize.min,
      spacing: UiSpace.s1,
      children: [
        FocusPet(pet: pet, status: status),
        UiText(
          switch (status) {
            FocusPetStatus.running => '$name is working alongside you',
            FocusPetStatus.paused => '$name is napping until you resume',
            FocusPetStatus.complete => '$name is celebrating with you',
            FocusPetStatus.idle => '$name is ready when you are',
          },
          size: UiTextSize.xs,
          weight: UiWeight.medium,
          color: ui.textMuted,
          align: TextAlign.center,
        ),
      ],
    );
  }
}
