import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_nickname_field.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet_sprites.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class PetPrimaryCard extends StatelessWidget {
  const PetPrimaryCard({
    required this.pet,
    required this.species,
    required this.treats,
    required this.now,
    required this.onBond,
    required this.onFeed,
    required this.onRename,
    super.key,
  });

  final Pet pet;
  final PetSpecies? species;
  final int treats;
  final DateTime now;
  final VoidCallback onBond;
  final VoidCallback onFeed;
  final ValueChanged<String> onRename;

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
        spacing: 16,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: petPrimaryColor(pet.speciesId),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'ACTIVE PRIMARY COMPANION',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              UiBadge(
                label: mood.label,
                variant: _moodVariant(mood),
                pill: true,
              ),
              const SizedBox(width: 6),
              UiBadge(
                label: '${stage.label} Form',
                variant: UiBadgeVariant.accentSubtle,
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ui.border),
            ),
            child: Column(
              spacing: 8,
              children: [
                UiPressable(
                  onTap: onBond,
                  builder: (context, pressed) => PixelPet(
                    speciesId: pet.speciesId,
                    stage: stage,
                    mood: mood,
                    size: 140,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(FontAwesomeIcons.paw, size: 11, color: ui.accent),
                    const SizedBox(width: 6),
                    Text(
                      cooldown > 0
                          ? 'Bond again in ${cooldown}m'
                          : 'Tap to bond (+5 Bond)',
                      style: uiTextStyle(
                        context,
                        fontSize: 12,
                        lineHeight: 16,
                        color: ui.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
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
                    const SizedBox(width: 8),
                    Text(
                      '(${species!.name})',
                      style: uiTextStyle(
                        context,
                        fontSize: 12,
                        lineHeight: 16,
                        color: ui.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
              if (species != null &&
                  ((species!.title ?? '').isNotEmpty ||
                      (species!.description ?? '').isNotEmpty))
                Text(
                  [species!.title, species!.description]
                      .where((part) => part != null && part.isNotEmpty)
                      .join(' • '),
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 19,
                    color: ui.textMuted,
                  ),
                ),
            ],
          ),
          _XpBlock(pet: pet, requiredXp: requiredXp, xpPercent: xpPercent),
          Row(
            spacing: 8,
            children: [
              _StatBox(
                icon: FontAwesomeIcons.heart,
                iconColor: ui.danger,
                value: '${pet.bondPoints}',
                label: 'Bond',
              ),
              _StatBox(
                icon: FontAwesomeIcons.drumstickBite,
                iconColor: ui.warning,
                value: '${pet.vitality}%',
                label: 'Vitality',
              ),
              _StatBox(
                icon: FontAwesomeIcons.brain,
                iconColor: ui.info,
                value: '${pet.wisdomPoints}',
                label: 'Wisdom',
              ),
              _StatBox(
                icon: FontAwesomeIcons.wandSparkles,
                iconColor: ui.accent,
                value: '${pet.spiritPoints}',
                label: 'Spirit',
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
              size: 13,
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        spacing: 6,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Level ${pet.level}',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '${pet.xp} / $requiredXp XP ($xpPercent%)',
                style: uiTextStyle(
                  context,
                  fontSize: 11,
                  lineHeight: 16,
                  color: ui.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: math.max(xpPercent, 4) / 100,
              minHeight: 8,
              backgroundColor: ui.surfaceInset,
              valueColor: AlwaysStoppedAnimation<Color>(ui.accent),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  nextEvolution,
                  style: uiTextStyle(
                    context,
                    fontSize: 10,
                    lineHeight: 15,
                    color: ui.textFaded,
                  ),
                ),
              ),
              Text(
                '+50 XP per meal',
                style: uiTextStyle(
                  context,
                  fontSize: 10,
                  lineHeight: 15,
                  color: ui.textFaded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final FaIconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ui.border),
        ),
        child: Column(
          spacing: 2,
          children: [
            FaIcon(icon, size: 13, color: iconColor),
            Text(
              value,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.text,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              label.toUpperCase(),
              style: uiTextStyle(
                context,
                fontSize: 9,
                lineHeight: 12,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
