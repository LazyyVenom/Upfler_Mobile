import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
  });

  final CollectibleCard card;
  final int count;
  final bool unlocked;
  final CollectibleCardSize size;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final fontSize = switch (size) {
      CollectibleCardSize.sm => 11.0,
      CollectibleCardSize.md => 12.0,
      CollectibleCardSize.lg => 14.0,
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
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: unlocked ? ui.success.withValues(alpha: 0.5) : ui.border,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: ui.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: ui.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FaIcon(
                    card.isPet
                        ? FontAwesomeIcons.paw
                        : FontAwesomeIcons.userTie,
                    size: 9,
                    color: ui.accent,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    card.isPet ? 'Pets' : card.slotLabel,
                    style: uiTextStyle(
                      context,
                      fontSize: 10,
                      lineHeight: 14,
                      color: ui.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: ui.surfaceInset,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ui.border),
              ),
              alignment: Alignment.center,
              child: card.isPet
                  ? PixelPet(
                      speciesId: card.petSpecies ?? card.targetValue ?? 'fox',
                      stage: PetStage.baby,
                      size: petSize,
                    )
                  : PixelAvatar(config: _avatarConfig(card), size: artSize),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            card.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: fontSize,
              lineHeight: fontSize * 1.3,
              color: ui.textHeading,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            card.perkSummary ?? card.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 10,
              lineHeight: 13,
              color: ui.textMuted,
            ),
          ),
          const SizedBox(height: 6),
          Divider(height: 1, color: ui.border),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    FaIcon(
                      unlocked ? FontAwesomeIcons.check : FontAwesomeIcons.lock,
                      size: 8,
                      color: unlocked ? ui.success : ui.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        unlocked ? 'Ready to Equip' : 'Unlock Progress',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: uiTextStyle(
                          context,
                          fontSize: 10,
                          lineHeight: 14,
                          color: unlocked ? ui.success : ui.textMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$count/$required',
                style: uiTextStyle(
                  context,
                  fontSize: 10,
                  lineHeight: 14,
                  color: unlocked ? ui.success : ui.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            spacing: 4,
            children: [
              for (var step = 0; step < required; step++)
                Expanded(
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: count > step
                          ? (unlocked ? ui.success : ui.accent)
                          : ui.surfaceOverlay,
                      borderRadius: BorderRadius.circular(999),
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ui.surfaceInset,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: ui.border),
        ),
        child: FaIcon(FontAwesomeIcons.gem, size: 40, color: ui.accent),
      ),
    );
  }
}
