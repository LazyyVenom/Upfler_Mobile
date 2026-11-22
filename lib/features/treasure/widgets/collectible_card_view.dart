import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

enum CollectibleCardSize { sm, md, lg }

class CollectibleCardView extends StatelessWidget {
  const CollectibleCardView({
    required this.card,
    this.currentCount = 0,
    this.isUnlocked,
    this.isFlipped = true,
    this.isInteractive = false,
    this.onFlip,
    this.onTap,
    this.size = CollectibleCardSize.md,
    this.animatePet = true,
    super.key,
  });

  final CollectibleCard card;
  final int currentCount;
  final bool? isUnlocked;
  final bool isFlipped;
  final bool isInteractive;
  final VoidCallback? onFlip;
  final VoidCallback? onTap;
  final CollectibleCardSize size;
  final bool animatePet;

  @override
  Widget build(BuildContext context) {
    final unlocked = isUnlocked ?? currentCount >= card.requiredCount;
    final dimensions = _dimensionsFor(size);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (!isFlipped && isInteractive && onFlip != null) {
          onFlip!();
        } else {
          onTap?.call();
        }
      },
      child: SizedBox(
        width: dimensions.width,
        height: dimensions.height,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: isFlipped ? 0 : math.pi),
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          builder: (context, angle, _) {
            final showBack = angle > math.pi / 2;
            final face = showBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(math.pi),
                    child: const _CardBack(),
                  )
                : _CardFront(
                    card: card,
                    count: currentCount,
                    unlocked: unlocked,
                    size: size,
                    animatePet: animatePet,
                  );
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(angle),
              child: face,
            );
          },
        ),
      ),
    );
  }

  static ({double width, double height}) _dimensionsFor(
    CollectibleCardSize size,
  ) => switch (size) {
    CollectibleCardSize.sm => (width: 185, height: 265),
    CollectibleCardSize.md => (width: 220, height: 310),
    CollectibleCardSize.lg => (width: 260, height: 360),
  };
}

class _CardFront extends StatelessWidget {
  const _CardFront({
    required this.card,
    required this.count,
    required this.unlocked,
    required this.size,
    required this.animatePet,
  });

  final CollectibleCard card;
  final int count;
  final bool unlocked;
  final CollectibleCardSize size;
  final bool animatePet;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final nameSize = switch (size) {
      CollectibleCardSize.sm => UiTextSize.s11,
      CollectibleCardSize.md => UiTextSize.xs,
      CollectibleCardSize.lg => UiTextSize.sm,
    };
    final artSize = switch (size) {
      CollectibleCardSize.sm => 64.0,
      CollectibleCardSize.md => 80.0,
      CollectibleCardSize.lg => 96.0,
    };
    final petSize = switch (size) {
      CollectibleCardSize.sm => 56.0,
      CollectibleCardSize.md => 72.0,
      CollectibleCardSize.lg => 88.0,
    };
    final required = card.requiredCount;

    return Container(
      padding: const EdgeInsets.all(UiSpace.s2_5),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(
          color: unlocked ? ui.success.withValues(alpha: 0.5) : ui.border,
          width: UiBorder.thick,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s2,
                vertical: UiSpace.s0_5,
              ),
              decoration: BoxDecoration(
                color: ui.surface,
                borderRadius: UiRadius.brMd,
                border: Border.all(color: ui.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FaIcon(
                    card.isPet
                        ? FontAwesomeIcons.paw
                        : FontAwesomeIcons.userTie,
                    size: UiIconSize.xs,
                    color: ui.accent,
                  ),
                  const SizedBox(width: UiSpace.s1_5),
                  UiText(
                    card.isPet ? 'Pets' : card.slotLabel,
                    size: UiTextSize.s10,
                    weight: UiWeight.semibold,
                    color: ui.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: UiSpace.s1_5),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: ui.surfaceInset,
                borderRadius: UiRadius.brXl,
                border: Border.all(color: ui.border),
              ),
              alignment: Alignment.center,
              child: card.isPet
                  ? PixelPet(
                      speciesId: card.petSpecies ?? card.targetValue ?? 'fox',
                      stage: PetStage.baby,
                      size: petSize,
                      animate: animatePet,
                    )
                  : PixelAvatar(config: _avatarConfig(card), size: artSize),
            ),
          ),
          const SizedBox(height: UiSpace.s1_5),
          UiText(
            card.name,
            size: nameSize,
            weight: UiWeight.bold,
            color: ui.textHeading,
            align: TextAlign.center,
            maxLines: 1,
          ),
          UiText(
            card.perkSummary ?? card.description,
            size: UiTextSize.s10,
            color: ui.textMuted,
            align: TextAlign.center,
            maxLines: 2,
          ),
          const SizedBox(height: UiSpace.s1_5),
          const UiDivider(),
          const SizedBox(height: UiSpace.s1_5),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    FaIcon(
                      unlocked ? FontAwesomeIcons.check : FontAwesomeIcons.lock,
                      size: UiIconSize.xs,
                      color: unlocked ? ui.success : ui.textMuted,
                    ),
                    const SizedBox(width: UiSpace.s1),
                    Flexible(
                      child: UiText(
                        unlocked ? 'Ready to Equip' : 'Unlock Progress',
                        size: UiTextSize.s10,
                        weight: UiWeight.semibold,
                        color: unlocked ? ui.success : ui.textMuted,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
              UiText(
                '$count/$required',
                size: UiTextSize.s10,
                weight: UiWeight.bold,
                color: unlocked ? ui.success : ui.accent,
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s1),
          Row(
            spacing: UiSpace.s1,
            children: [
              for (var step = 0; step < required; step++)
                Expanded(
                  child: Container(
                    height: UiSpace.s1_5,
                    decoration: BoxDecoration(
                      color: count > step
                          ? (unlocked ? ui.success : ui.accent)
                          : ui.surfaceOverlay,
                      borderRadius: UiRadius.brFull,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  PixelAvatarConfig _avatarConfig(CollectibleCard card) {
    return PixelAvatarConfig.fromJson({
      ...?card.avatarPreview,
      'background': 'none',
    });
  }
}

class _CardBack extends StatelessWidget {
  const _CardBack();

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border, width: UiBorder.thick),
      ),
      child: Container(
        padding: const EdgeInsets.all(UiSpace.s4),
        decoration: BoxDecoration(
          color: ui.surfaceInset,
          borderRadius: UiRadius.brXl2,
          border: Border.all(color: ui.border),
        ),
        child: FaIcon(FontAwesomeIcons.gem, size: 40, color: ui.accent),
      ),
    );
  }
}
