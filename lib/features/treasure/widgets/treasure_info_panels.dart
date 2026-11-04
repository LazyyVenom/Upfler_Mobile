import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_list_row.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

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
      spacing: UiSpace.s4,
      children: [
        UiSectionCard(
          heading: 'Collection Progress',
          child: Container(
            padding: const EdgeInsets.all(UiSpace.s3_5),
            decoration: BoxDecoration(
              color: ui.surface,
              borderRadius: UiRadius.brXl2,
              border: Border.all(color: ui.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s3,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UiText(
                        'Unlocked Items',
                        size: UiTextSize.xs,
                        weight: UiWeight.bold,
                        color: ui.text,
                      ),
                    ),
                    UiText(
                      '$unlocked / $total ($percent%)',
                      size: UiTextSize.xs,
                      weight: UiWeight.black,
                      color: ui.accent,
                    ),
                  ],
                ),
                UiProgressCapsule(
                  value: percent,
                  max: 100,
                  size: UiProgressCapsuleSize.md,
                  bordered: true,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: ui.border)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: UiSpace.s1),
                    child: Row(
                      spacing: UiSpace.s2,
                      children: [
                        Expanded(
                          child: UiStatTile(
                            value: '${treasure.stats.totalChestsOpened}',
                            label: 'Chests Opened',
                            valueSize: UiTextSize.sm,
                            labelSize: UiTextSize.s10,
                            tone: UiStatTileTone.inset,
                            padding: const EdgeInsets.all(UiSpace.s2),
                          ),
                        ),
                        Expanded(
                          child: UiStatTile(
                            value: '${treasure.stats.totalCardsCollected}',
                            label: 'Cards Drawn',
                            valueSize: UiTextSize.sm,
                            labelSize: UiTextSize.s10,
                            tone: UiStatTileTone.inset,
                            padding: const EdgeInsets.all(UiSpace.s2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (treasure.history.isNotEmpty)
          UiSectionCard(
            heading: 'Recent Openings',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s1_5,
              children: [
                for (final opening in treasure.history)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: UiSpace.s1),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '${opening.tier.chestName}  ',
                                  style: context.text(
                                    UiTextSize.xs,
                                    weight: UiWeight.medium,
                                    color: ui.text,
                                  ),
                                ),
                                TextSpan(
                                  text: opening.drawn
                                      .map((d) => d.card.name)
                                      .join(', '),
                                  style: context.text(
                                    UiTextSize.s11,
                                    color: ui.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: UiSpace.s2),
                        UiText(
                          DateFormat('MMM d').format(
                            inTimeZone(
                              opening.openedAt,
                              ref.watch(profileTimeZoneProvider),
                            ),
                          ),
                          size: UiTextSize.s11,
                          color: ui.textFaded,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        UiSectionCard(
          heading: 'Equip & Welcome',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: UiSpace.s2,
            children: [
              UiListRow(
                leading: const _LinkIcon(icon: FontAwesomeIcons.userTie),
                title: 'Avatar Studio',
                subtitle: 'Equip unlocked skins',
                trailing: FaIcon(
                  FontAwesomeIcons.arrowRight,
                  size: UiIconSize.sm,
                  color: ui.textMuted,
                ),
                onTap: () => context.go('/you?studio=1'),
              ),
              UiListRow(
                leading: const _LinkIcon(icon: FontAwesomeIcons.paw),
                title: 'Pet Sanctuary',
                subtitle: 'Summon pet companions',
                trailing: FaIcon(
                  FontAwesomeIcons.arrowRight,
                  size: UiIconSize.sm,
                  color: ui.textMuted,
                ),
                onTap: () => context.push('/you/settings/pets'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LinkIcon extends StatelessWidget {
  const _LinkIcon({required this.icon});

  final FaIconData icon;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(UiSpace.s2),
      decoration: BoxDecoration(
        color: ui.surfaceInset,
        borderRadius: UiRadius.brLg,
      ),
      child: FaIcon(icon, size: UiIconSize.md, color: ui.accent),
    );
  }
}
