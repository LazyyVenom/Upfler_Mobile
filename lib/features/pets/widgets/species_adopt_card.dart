import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const petAdoptTreatCost = 3;

class SpeciesAdoptCard extends StatelessWidget {
  const SpeciesAdoptCard({
    required this.species,
    required this.treats,
    required this.onAdopt,
    super.key,
  });

  final PetSpecies species;
  final int treats;
  final VoidCallback onAdopt;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final locked = !species.starterAvailable && !species.isUnlocked;
    final canAdopt = !locked && treats >= petAdoptTreatCost;
    final unlockLevel = species.unlockLevel;

    return Container(
      padding: const EdgeInsets.all(UiSpace.s4),
      decoration: BoxDecoration(
        color: ui.surfaceInset,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2_5,
        children: [
          Row(
            children: [
              if (locked) ...[
                FaIcon(
                  FontAwesomeIcons.lock,
                  size: UiIconSize.sm,
                  color: ui.textMuted,
                ),
                const SizedBox(width: UiSpace.s2),
              ],
              Expanded(
                child: UiText(
                  species.name,
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.text,
                  maxLines: 1,
                ),
              ),
              if (species.title != null)
                UiText(
                  species.title!,
                  size: UiTextSize.s10,
                  color: ui.textMuted,
                ),
            ],
          ),
          Container(
            height: 112,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: UiRadius.brXl,
              border: Border.all(color: ui.border),
            ),
            child: Opacity(
              opacity: 0.4,
              child: ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: PixelPet(
                  speciesId: species.id,
                  stage: PetStage.baby,
                  size: 60,
                  animate: false,
                ),
              ),
            ),
          ),
          if (species.description != null)
            UiText(
              species.description!,
              size: UiTextSize.s11,
              maxLines: 2,
              color: ui.textMuted,
            ),
          Column(
            spacing: UiSpace.s1_5,
            children: [
              if (locked && unlockLevel != null)
                UiText(
                  'Reach level $unlockLevel',
                  align: TextAlign.center,
                  size: UiTextSize.s10,
                  color: ui.textMuted,
                ),
              UiButton(
                label: 'Adopt ($petAdoptTreatCost Treats)',
                variant: UiButtonVariant.dark,
                size: UiButtonSize.sm,
                fullWidth: true,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.egg,
                  size: UiIconSize.sm,
                ),
                onPressed: canAdopt ? onAdopt : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
