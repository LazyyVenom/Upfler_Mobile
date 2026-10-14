import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class TreasureInfoPanels extends ConsumerWidget {
  const TreasureInfoPanels({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final treasure = ref.watch(treasureProvider);
    final total = treasure.cards.length;
    final unlocked = treasure.cards
        .where((card) => treasure.isUnlocked(card.id))
        .length;
    final percent = total > 0 ? (unlocked / total * 100).round() : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        _PanelSection(
          heading: 'Collection Progress',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Unlocked Items',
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
                    '$unlocked / $total ($percent%)',
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.accent,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: percent / 100,
                  minHeight: 8,
                  backgroundColor: ui.surfaceInset,
                  valueColor: AlwaysStoppedAnimation<Color>(ui.accent),
                ),
              ),
              Row(
                spacing: 8,
                children: [
                  _StatTile(
                    value: '${treasure.stats.totalChestsOpened}',
                    label: 'Chests Opened',
                  ),
                  _StatTile(
                    value: '${treasure.stats.totalCardsCollected}',
                    label: 'Cards Drawn',
                  ),
                ],
              ),
            ],
          ),
        ),
        if (treasure.history.isNotEmpty)
          _PanelSection(
            heading: 'Recent Openings',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                for (final opening in treasure.history)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${opening.tier.chestName}  ',
                                style: uiTextStyle(
                                  context,
                                  fontSize: 12,
                                  lineHeight: 16,
                                  color: ui.text,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text: opening.drawn
                                    .map((d) => d.card.name)
                                    .join(', '),
                                style: uiTextStyle(
                                  context,
                                  fontSize: 11,
                                  lineHeight: 16,
                                  color: ui.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('MMM d').format(opening.openedAt.toLocal()),
                        style: uiTextStyle(
                          context,
                          fontSize: 11,
                          lineHeight: 16,
                          color: ui.textFaded,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        _PanelSection(
          heading: 'Equip & Welcome',
          child: Column(
            spacing: 8,
            children: [
              _LinkRow(
                icon: FontAwesomeIcons.userTie,
                title: 'Avatar Studio',
                subtitle: 'Equip unlocked skins',
                onTap: () => context.go('/you?studio=1'),
              ),
              _LinkRow(
                icon: FontAwesomeIcons.paw,
                title: 'Pet Sanctuary',
                subtitle: 'Summon pet companions',
                onTap: () => context.go('/pets'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PanelSection extends StatelessWidget {
  const _PanelSection({required this.heading, required this.child});

  final String heading;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(
          heading.toUpperCase(),
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textHeading,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
        UiCard(size: UiCardSize.sm, child: child),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: ui.surfaceInset,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: uiTextStyle(
                context,
                fontSize: 14,
                lineHeight: 20,
                color: ui.text,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: uiTextStyle(
                context,
                fontSize: 10,
                lineHeight: 14,
                color: ui.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final FaIconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ui.border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: ui.surfaceInset,
                borderRadius: BorderRadius.circular(8),
              ),
              child: FaIcon(icon, size: 13, color: ui.accent),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.text,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: uiTextStyle(
                      context,
                      fontSize: 10,
                      lineHeight: 14,
                      color: ui.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            FaIcon(FontAwesomeIcons.arrowRight, size: 11, color: ui.textMuted),
          ],
        ),
      ),
    );
  }
}
