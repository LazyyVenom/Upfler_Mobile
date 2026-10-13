import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const petAdoptTreatCost = 3;

class SpeciesAdoptCard extends StatelessWidget {
  const SpeciesAdoptCard({
    required this.species,
    required this.treats,
    required this.cardsOwned,
    required this.cardsRequired,
    required this.onSummon,
    required this.onAdoptWithTreats,
    super.key,
  });

  final PetSpecies species;
  final int treats;
  final int cardsOwned;
  final int? cardsRequired;
  final VoidCallback onSummon;
  final VoidCallback onAdoptWithTreats;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isStarter = species.starterAvailable;
    final unlocked = !isStarter && species.isUnlocked;
    final canAdoptWithTreats = treats >= petAdoptTreatCost && isStarter;
    final showCardProgress = !isStarter && species.unlockCardId != null;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ui.surfaceInset,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Row(
            children: [
              if (!isStarter && !unlocked) ...[
                FaIcon(FontAwesomeIcons.lock, size: 11, color: ui.textMuted),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  species.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (species.title != null)
                Text(
                  species.title!,
                  style: uiTextStyle(
                    context,
                    fontSize: 10,
                    lineHeight: 14,
                    color: ui.textMuted,
                  ),
                ),
            ],
          ),
          Container(
            height: 112,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: BorderRadius.circular(12),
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
                ),
              ),
            ),
          ),
          if (species.description != null)
            Text(
              species.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 11,
                lineHeight: 16,
                color: ui.textMuted,
              ),
            ),
          Column(
            spacing: 6,
            children: [
              if (unlocked)
                UiButton(
                  label: 'Summon',
                  variant: UiButtonVariant.accent,
                  size: UiButtonSize.sm,
                  fullWidth: true,
                  leftIcon: const FaIcon(
                    FontAwesomeIcons.wandSparkles,
                    size: 11,
                  ),
                  onPressed: onSummon,
                )
              else if (showCardProgress)
                Text(
                  cardsRequired != null
                      ? '$cardsOwned/$cardsRequired Cards'
                      : '$cardsOwned Cards',
                  textAlign: TextAlign.center,
                  style: uiTextStyle(
                    context,
                    fontSize: 10,
                    lineHeight: 14,
                    color: ui.textMuted,
                  ),
                ),
              UiButton(
                label: 'Adopt ($petAdoptTreatCost Treats)',
                variant: UiButtonVariant.dark,
                size: UiButtonSize.sm,
                fullWidth: true,
                leftIcon: const FaIcon(FontAwesomeIcons.egg, size: 11),
                onPressed: canAdoptWithTreats ? onAdoptWithTreats : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
