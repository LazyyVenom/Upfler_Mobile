import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  pet.nickname,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w700,
                  ),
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
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ui.border),
            ),
            child: PixelPet(speciesId: pet.speciesId, stage: stage, size: 72),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                'Level ${pet.level}',
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 16,
                  color: ui.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${pet.bondPoints} Bond • ${pet.vitality}% Vitality',
                style: uiTextStyle(
                  context,
                  fontSize: 10,
                  lineHeight: 14,
                  color: ui.textMuted,
                ),
              ),
            ],
          ),
          if (pet.isPrimary)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: ui.accentMuted,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ui.accent.withValues(alpha: 0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6,
                children: [
                  FaIcon(FontAwesomeIcons.check, size: 11, color: ui.accent),
                  Text(
                    'Active Companion',
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.accent,
                      fontWeight: FontWeight.w700,
                    ),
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
