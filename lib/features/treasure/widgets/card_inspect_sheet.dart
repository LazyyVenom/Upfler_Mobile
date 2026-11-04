import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/widgets/collectible_card_view.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class CardInspectSheet extends StatelessWidget {
  const CardInspectSheet({
    required this.card,
    required this.currentCount,
    required this.isUnlocked,
    super.key,
  });

  final CollectibleCard card;
  final int currentCount;
  final bool isUnlocked;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final cardsNeeded = (card.requiredCount - currentCount).clamp(
      0,
      card.requiredCount,
    );
    final destination = card.isPet ? '/you/settings/pets' : '/you?studio=1';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: UiSpace.s4,
      children: [
        CollectibleCardView(
          card: card,
          currentCount: currentCount,
          isUnlocked: isUnlocked,
          size: CollectibleCardSize.lg,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s2_5,
              vertical: UiSpace.s1,
            ),
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              borderRadius: UiRadius.brFull,
              border: Border.all(color: ui.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FaIcon(
                  card.isPet ? FontAwesomeIcons.paw : FontAwesomeIcons.userTie,
                  size: UiIconSize.sm,
                  color: ui.accent,
                ),
                const SizedBox(width: UiSpace.s1_5),
                UiText(
                  card.isPet ? 'Pets' : 'Skin: ${card.slotLabel}',
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.textSecondary,
                ),
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: UiSpace.s1_5,
          children: [
            UiText(
              card.name,
              size: UiTextSize.xl,
              weight: UiWeight.black,
              color: ui.textHeading,
            ),
            if (card.description.isNotEmpty)
              UiText(
                card.description,
                size: UiTextSize.xs,
                leading: UiLeading.normal,
                color: ui.textSecondary,
              ),
          ],
        ),
        if (card.perkSummary != null)
          _InfoBox(
            icon: FontAwesomeIcons.wandMagicSparkles,
            title: 'Special Trait',
            body: card.perkSummary!,
          ),
        _InfoBox(
          title: 'Unlock Condition',
          trailing: '$currentCount / ${card.requiredCount} Cards',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s2,
            children: [
              UiProgressCapsule(
                value: currentCount.clamp(0, card.requiredCount),
                max: card.requiredCount,
                size: UiProgressCapsuleSize.md,
                bordered: true,
              ),
              Row(
                spacing: UiSpace.s1_5,
                children: [
                  FaIcon(
                    isUnlocked ? FontAwesomeIcons.check : FontAwesomeIcons.lock,
                    size: UiIconSize.sm,
                    color: isUnlocked ? ui.success : ui.textMuted,
                  ),
                  Expanded(
                    child: UiText(
                      isUnlocked
                          ? '${card.requiredCount} cards collected! This item is fully unlocked and ready to equip.'
                          : 'Collect $cardsNeeded more card${cardsNeeded > 1 ? 's' : ''} from Wooden, Iron, or Gold chests to unlock.',
                      size: UiTextSize.s11,
                      color: ui.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: UiSpace.s2,
          children: [
            UiButton(
              label: 'Close',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.sm,
              onPressed: () => Navigator.of(context).pop(),
            ),
            if (isUnlocked)
              UiButton(
                label: card.isPet
                    ? 'Go to Pet Sanctuary'
                    : 'Go to Avatar Studio',
                variant: UiButtonVariant.dark,
                size: UiButtonSize.sm,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.sm,
                ),
                onPressed: () {
                  final router = GoRouter.of(context);
                  Navigator.of(context).pop();
                  router.go(destination);
                },
              )
            else
              UiButton(
                label: 'Find in Chests',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.sm,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.lock,
                  size: UiIconSize.sm,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
          ],
        ),
      ],
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({
    required this.title,
    this.icon,
    this.body,
    this.trailing,
    this.child,
  });

  final String title;
  final FaIconData? icon;
  final String? body;
  final String? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s2,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                FaIcon(icon, size: UiIconSize.md, color: ui.textMuted),
                const SizedBox(width: UiSpace.s2),
              ],
              Expanded(
                child: UiText(
                  title,
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  color: ui.text,
                ),
              ),
              if (trailing != null)
                UiText(
                  trailing!,
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  color: ui.text,
                ),
            ],
          ),
          if (body != null)
            UiText(body!, size: UiTextSize.xs, color: ui.textSecondary),
          ?child,
        ],
      ),
    );
  }
}
