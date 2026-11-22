import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_nickname_field.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_quote_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PetPrimaryCard extends StatelessWidget {
  const PetPrimaryCard({
    required this.pet,
    required this.species,
    required this.treats,
    required this.now,
    required this.onBond,
    required this.onFeed,
    required this.onRename,
    this.anim,
    this.quote,
    super.key,
  });

  final Pet pet;
  final PetSpecies? species;
  final int treats;
  final DateTime now;
  final VoidCallback onBond;
  final VoidCallback onFeed;
  final ValueChanged<String> onRename;
  final PetAnim? anim;
  final Quote? quote;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final stage = petStageForLevel(pet.level);
    final mood = calculatePetMood(pet, now);
    final cooldown = bondCooldownMinutes(pet, now);
    final requiredXp = requiredXpForLevel(pet.level);
    final xpPercent = math.min(100, (pet.xp / requiredXp * 100).round());
    final canFeed = treats > 0 && pet.vitality < 100;

    return UiCard(
      size: UiCardSize.lg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s4,
        children: [
          Row(
            children: [
              Container(
                width: UiSpace.s2_5,
                height: UiSpace.s2_5,
                decoration: BoxDecoration(
                  color: petPrimaryColor(pet.speciesId),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: UiSpace.s2_5),
              Expanded(
                child: UiText(
                  'ACTIVE PRIMARY COMPANION',
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  tracking: UiTracking.wider,
                  color: ui.textMuted,
                ),
              ),
              UiBadge(
                label: mood.label,
                variant: _moodVariant(mood),
                pill: true,
              ),
              const SizedBox(width: UiSpace.s1_5),
              UiBadge(
                label: '${stage.label} Form',
                variant: UiBadgeVariant.accentSubtle,
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(UiSpace.s5),
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              borderRadius: UiRadius.brXl2,
              border: Border.all(color: ui.border),
            ),
            child: Column(
              spacing: UiSpace.s2,
              children: [
                UiPressable(
                  onTap: onBond,
                  builder: (context, pressed) => PixelPet(
                    speciesId: pet.speciesId,
                    stage: stage,
                    mood: mood,
                    anim:
                        anim ??
                        (mood == PetMood.sleepy
                            ? PetAnim.sleeping
                            : PetAnim.idle),
                    size: 140,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.paw,
                      size: UiIconSize.sm,
                      color: ui.accent,
                    ),
                    const SizedBox(width: UiSpace.s1_5),
                    UiText(
                      cooldown > 0
                          ? 'Bond again in ${cooldown}m'
                          : 'Tap to bond (+5 Bond)',
                      size: UiTextSize.xs,
                      weight: UiWeight.medium,
                      color: ui.textMuted,
                    ),
                  ],
                ),
                if (quote != null)
                  Padding(
                    padding: const EdgeInsets.only(top: UiSpace.s2),
                    child: PetQuoteBubble(quote: quote!),
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s1,
            children: [
              Row(
                children: [
                  Flexible(
                    child: PetNicknameField(
                      key: ValueKey(pet.id),
                      nickname: pet.nickname,
                      onSave: onRename,
                    ),
                  ),
                  if (species != null) ...[
                    const SizedBox(width: UiSpace.s2),
                    UiText(
                      '(${species!.name})',
                      size: UiTextSize.xs,
                      weight: UiWeight.medium,
                      color: ui.textMuted,
                    ),
                  ],
                ],
              ),
              if (species != null &&
                  ((species!.title ?? '').isNotEmpty ||
                      (species!.description ?? '').isNotEmpty))
                UiText(
                  [species!.title, species!.description]
                      .where((part) => part != null && part.isNotEmpty)
                      .join(' • '),
                  size: UiTextSize.xs,
                  leading: UiLeading.relaxed,
                  color: ui.textMuted,
                ),
            ],
          ),
          _XpBlock(pet: pet, requiredXp: requiredXp, xpPercent: xpPercent),
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiStatTile(
                  icon: FontAwesomeIcons.heart,
                  iconColor: ui.danger,
                  value: '${pet.bondPoints}',
                  label: 'BOND',
                  valueSize: UiTextSize.xs,
                  labelSize: UiTextSize.s9,
                  align: UiStatTileAlign.center,
                  layout: UiStatTileLayout.iconAbove,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                  spacing: UiSpace.s0_5,
                ),
              ),
              Expanded(
                child: UiStatTile(
                  icon: FontAwesomeIcons.drumstickBite,
                  iconColor: ui.warning,
                  value: '${pet.vitality}%',
                  label: 'VITALITY',
                  valueSize: UiTextSize.xs,
                  labelSize: UiTextSize.s9,
                  align: UiStatTileAlign.center,
                  layout: UiStatTileLayout.iconAbove,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                  spacing: UiSpace.s0_5,
                ),
              ),
              Expanded(
                child: UiStatTile(
                  icon: FontAwesomeIcons.brain,
                  iconColor: ui.info,
                  value: '${pet.wisdomPoints}',
                  label: 'WISDOM',
                  valueSize: UiTextSize.xs,
                  labelSize: UiTextSize.s9,
                  align: UiStatTileAlign.center,
                  layout: UiStatTileLayout.iconAbove,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                  spacing: UiSpace.s0_5,
                ),
              ),
              Expanded(
                child: UiStatTile(
                  icon: FontAwesomeIcons.wandSparkles,
                  iconColor: ui.accent,
                  value: '${pet.spiritPoints}',
                  label: 'SPIRIT',
                  valueSize: UiTextSize.xs,
                  labelSize: UiTextSize.s9,
                  align: UiStatTileAlign.center,
                  layout: UiStatTileLayout.iconAbove,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                  spacing: UiSpace.s0_5,
                ),
              ),
            ],
          ),
          UiButton(
            label: pet.vitality >= 100
                ? 'Vitality full'
                : 'Feed Treat ($treats available)',
            variant: UiButtonVariant.dark,
            fullWidth: true,
            leftIcon: FaIcon(
              FontAwesomeIcons.drumstickBite,
              size: UiIconSize.md,
              color: ui.warning,
            ),
            onPressed: canFeed ? onFeed : null,
          ),
        ],
      ),
    );
  }

  UiBadgeVariant _moodVariant(PetMood mood) => switch (mood) {
    PetMood.sleepy => UiBadgeVariant.info,
    PetMood.hungry => UiBadgeVariant.warning,
    PetMood.content => UiBadgeVariant.success,
    PetMood.ecstatic => UiBadgeVariant.accent,
  };
}

class _XpBlock extends StatelessWidget {
  const _XpBlock({
    required this.pet,
    required this.requiredXp,
    required this.xpPercent,
  });

  final Pet pet;
  final int requiredXp;
  final int xpPercent;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final nextEvolution = pet.level < 10
        ? 'Next evolution at Level ${petStage1MaxLevel + 1}'
        : pet.level < 25
        ? 'Awakened evolution at Level ${petStage2MaxLevel + 1}'
        : 'Max Awakened Form';
    return Container(
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Column(
        spacing: UiSpace.s1_5,
        children: [
          Row(
            children: [
              Expanded(
                child: UiText(
                  'Level ${pet.level}',
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  color: ui.text,
                ),
              ),
              UiText(
                '${pet.xp} / $requiredXp XP ($xpPercent%)',
                size: UiTextSize.s11,
                weight: UiWeight.medium,
                color: ui.textMuted,
              ),
            ],
          ),
          UiProgressCapsule(
            value: math.max(xpPercent, 4),
            max: 100,
            size: UiProgressCapsuleSize.md,
            bordered: true,
          ),
          Row(
            children: [
              Expanded(
                child: UiText(
                  nextEvolution,
                  size: UiTextSize.s10,
                  color: ui.textFaded,
                ),
              ),
              UiText(
                '+50 XP per meal',
                size: UiTextSize.s10,
                color: ui.textFaded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
