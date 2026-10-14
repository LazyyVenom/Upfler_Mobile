import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/widgets/collectible_card_view.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
    final destination = card.isPet ? '/pets' : '/you?studio=1';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 16,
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
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: ui.surfaceInset,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: ui.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FaIcon(
                  card.isPet ? FontAwesomeIcons.paw : FontAwesomeIcons.userTie,
                  size: 11,
                  color: ui.accent,
                ),
                const SizedBox(width: 6),
                Text(
                  card.isPet ? 'Pets' : 'Skin: ${card.slotLabel}',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Text(
              card.name,
              style: uiTextStyle(
                context,
                fontSize: 20,
                lineHeight: 26,
                color: ui.textHeading,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (card.description.isNotEmpty)
              Text(
                card.description,
                style: uiTextStyle(
                  context,
                  fontSize: 12,
                  lineHeight: 18,
                  color: ui.textSecondary,
                ),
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
            spacing: 8,
            children: [
              UiProgressCapsule(
                value: currentCount.clamp(0, card.requiredCount),
                max: card.requiredCount,
                size: UiProgressCapsuleSize.sm,
              ),
              Row(
                spacing: 6,
                children: [
                  FaIcon(
                    isUnlocked ? FontAwesomeIcons.check : FontAwesomeIcons.lock,
                    size: 11,
                    color: isUnlocked ? ui.success : ui.textMuted,
                  ),
                  Expanded(
                    child: Text(
                      isUnlocked
                          ? '${card.requiredCount} cards collected! This item is fully unlocked and ready to equip.'
                          : 'Collect $cardsNeeded more card${cardsNeeded > 1 ? 's' : ''} from Wooden, Iron, or Gold chests to unlock.',
                      style: uiTextStyle(
                        context,
                        fontSize: 11,
                        lineHeight: 16,
                        color: ui.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: 8,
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
                leftIcon: const FaIcon(FontAwesomeIcons.check, size: 12),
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
                leftIcon: const FaIcon(FontAwesomeIcons.lock, size: 12),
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                FaIcon(icon, size: 14, color: ui.textMuted),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  title,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (trailing != null)
                Text(
                  trailing!,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          if (body != null)
            Text(
              body!,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.textSecondary,
              ),
            ),
          ?child,
        ],
      ),
    );
  }
}
