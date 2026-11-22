import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PetRosterCard extends StatelessWidget {
  const PetRosterCard({
    required this.pet,
    required this.onMakePrimary,
    super.key,
  });

  final Pet pet;
  final VoidCallback onMakePrimary;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final stage = petStageForLevel(pet.level);
    return UiCard(
      variant: pet.isPrimary
          ? UiCardVariant.highlighted
          : UiCardVariant.standard,
      size: UiCardSize.sm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2_5,
        children: [
          Row(
            children: [
              Expanded(
                child: UiText(
                  pet.nickname,
                  size: UiTextSize.sm,
                  weight: UiWeight.bold,
                  color: ui.textHeading,
                  maxLines: 1,
                ),
              ),
              UiBadge(
                label: stage.label,
                variant: UiBadgeVariant.accentSubtle,
                size: UiBadgeSize.xs,
              ),
            ],
          ),
          Container(
            height: 112,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              borderRadius: UiRadius.brXl,
              border: Border.all(color: ui.border),
            ),
            child: PixelPet(
              speciesId: pet.speciesId,
              stage: stage,
              size: 72,
              animate: false,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s0_5,
            children: [
              UiText(
                'Level ${pet.level}',
                size: UiTextSize.xs,
                weight: UiWeight.semibold,
                color: ui.text,
              ),
              UiText(
                '${pet.bondPoints} Bond • ${pet.vitality}% Vitality',
                size: UiTextSize.s10,
                color: ui.textMuted,
              ),
            ],
          ),
          if (pet.isPrimary)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: UiSpace.s1_5),
              decoration: BoxDecoration(
                color: ui.accentMuted,
                borderRadius: UiRadius.brXl,
                border: Border.all(color: ui.accent.withValues(alpha: 0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: UiSpace.s1_5,
                children: [
                  FaIcon(
                    FontAwesomeIcons.check,
                    size: UiIconSize.sm,
                    color: ui.accent,
                  ),
                  UiText(
                    'Active Companion',
                    size: UiTextSize.xs,
                    weight: UiWeight.bold,
                    color: ui.accent,
                  ),
                ],
              ),
            )
          else
            UiButton(
              label: 'Make Primary',
              variant: UiButtonVariant.secondary,
              size: UiButtonSize.sm,
              fullWidth: true,
              onPressed: onMakePrimary,
            ),
        ],
      ),
    );
  }
}
