import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/features/treasure/widgets/card_inspect_sheet.dart';
import 'package:upfler_mobile/features/treasure/widgets/collectible_card_view.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

enum CardAlbumFilter { all, skin, pet, unlocked, inProgress }

const _slotOptions = <({String id, String label})>[
  (id: 'hairStyle', label: 'Hair Styles'),
  (id: 'hairColor', label: 'Hair Dyes'),
  (id: 'eyes', label: 'Eyes & Expressions'),
  (id: 'eyeColor', label: 'Eye Colors'),
  (id: 'headwear', label: 'Headwear'),
  (id: 'glasses', label: 'Glasses & Visors'),
  (id: 'accessory', label: 'Accessories'),
  (id: 'facialHair', label: 'Facial Hair'),
  (id: 'aura', label: 'Astral Auras'),
  (id: 'skinTone', label: 'Skin Tones'),
  (id: 'background', label: 'Backdrops'),
];

class CardAlbumView extends ConsumerStatefulWidget {
  const CardAlbumView({super.key});

  @override
  ConsumerState<CardAlbumView> createState() => _CardAlbumViewState();
}

class _CardAlbumViewState extends ConsumerState<CardAlbumView> {
  CardAlbumFilter _filter = CardAlbumFilter.all;
  String _slot = 'all';
  String _query = '';

  List<CollectibleCard> _filtered(TreasureState treasure) {
    final q = _query.trim().toLowerCase();
    return treasure.cards.where((card) {
      final count = treasure.cardCount(card.id);
      final unlocked = treasure.isUnlocked(card.id);
      final matchesFilter = switch (_filter) {
        CardAlbumFilter.all => true,
        CardAlbumFilter.skin => !card.isPet,
        CardAlbumFilter.pet => card.isPet,
        CardAlbumFilter.unlocked => unlocked,
        CardAlbumFilter.inProgress => count > 0 && !unlocked,
      };
      if (!matchesFilter) {
        return false;
      }
      if (_slot != 'all' && !card.isPet && card.slot != _slot) {
        return false;
      }
      if (q.isNotEmpty) {
        return card.name.toLowerCase().contains(q) ||
            card.description.toLowerCase().contains(q) ||
            (card.slot?.toLowerCase().contains(q) ?? false);
      }
      return true;
    }).toList();
  }

  void _inspect(CollectibleCard card, TreasureState treasure) {
    showUiSheet<void>(
      context,
      title: 'Card Details',
      builder: (_) => CardInspectSheet(
        card: card,
        currentCount: treasure.cardCount(card.id),
        isUnlocked: treasure.isUnlocked(card.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final treasure = ref.watch(treasureProvider);
    if (!treasure.loaded || !treasure.catalogLoaded) {
      return const UiSkeletonGrid(count: 6);
    }

    final cards = treasure.cards;
    final total = cards.length;
    final unlockedCount = cards.where((c) => treasure.isUnlocked(c.id)).length;
    final percent = total > 0 ? (unlockedCount / total * 100).round() : 0;
    final requiredCounts = cards.map((c) => c.requiredCount).toSet();
    final visible = _filtered(treasure);

    final filters = <({CardAlbumFilter id, String label, int count})>[
      (id: CardAlbumFilter.all, label: 'All Cards', count: total),
      (
        id: CardAlbumFilter.skin,
        label: 'User Skins',
        count: cards.where((c) => !c.isPet).length,
      ),
      (
        id: CardAlbumFilter.pet,
        label: 'Pet Cards',
        count: cards.where((c) => c.isPet).length,
      ),
      (id: CardAlbumFilter.unlocked, label: 'Unlocked', count: unlockedCount),
      (
        id: CardAlbumFilter.inProgress,
        label: 'In Progress',
        count: cards
            .where(
              (c) => treasure.cardCount(c.id) > 0 && !treasure.isUnlocked(c.id),
            )
            .length,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s5,
      children: [
        Container(
          padding: const EdgeInsets.all(UiSpace.s4),
          decoration: BoxDecoration(
            color: ui.surface,
            borderRadius: UiRadius.brXl2,
            border: Border.all(color: ui.border),
            boxShadow: UiShadow.xs2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s2,
            children: [
              Row(
                children: [
                  Flexible(
                    child: UiText(
                      'Card Album & Vault',
                      size: UiTextSize.base,
                      weight: UiWeight.black,
                      color: ui.textHeading,
                    ),
                  ),
                  const SizedBox(width: UiSpace.s2),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: ui.accent.withValues(alpha: 0.15),
                      borderRadius: UiRadius.brFull,
                      border: Border.all(
                        color: ui.accent.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: UiSpace.s2,
                        vertical: UiSpace.s0_5,
                      ),
                      child: UiText(
                        '$unlockedCount / $total Unlocked ($percent%)',
                        size: UiTextSize.s10,
                        weight: UiWeight.extrabold,
                        color: ui.accent,
                      ),
                    ),
                  ),
                ],
              ),
              if (requiredCounts.length == 1)
                UiText(
                  'Collect ${requiredCounts.first} cards of any skin or pet to unlock them permanently for your avatar and sanctuary.',
                  size: UiTextSize.xs,
                  color: ui.textMuted,
                ),
              Row(
                children: [
                  Expanded(
                    child: UiText(
                      'Album Completion',
                      size: UiTextSize.s11,
                      weight: UiWeight.bold,
                      color: ui.text,
                    ),
                  ),
                  UiText(
                    '$percent%',
                    size: UiTextSize.s11,
                    weight: UiWeight.bold,
                    color: ui.accent,
                  ),
                ],
              ),
              UiProgressCapsule(
                value: percent,
                max: 100,
                size: UiProgressCapsuleSize.lg,
                bordered: true,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(UiSpace.s3_5),
          decoration: BoxDecoration(
            color: ui.surface,
            borderRadius: UiRadius.brXl2,
            border: Border.all(color: ui.border),
            boxShadow: UiShadow.xs2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: UiSpace.s3,
            children: [
              Wrap(
                spacing: UiSpace.s1_5,
                runSpacing: UiSpace.s1_5,
                children: [
                  for (final filter in filters)
                    UiButton(
                      label: '${filter.label} (${filter.count})',
                      variant: _filter == filter.id
                          ? UiButtonVariant.dark
                          : UiButtonVariant.outline,
                      size: UiButtonSize.xs,
                      leftIcon: filter.id == CardAlbumFilter.skin
                          ? const FaIcon(
                              FontAwesomeIcons.userTie,
                              size: UiIconSize.xs,
                            )
                          : filter.id == CardAlbumFilter.pet
                          ? const FaIcon(
                              FontAwesomeIcons.paw,
                              size: UiIconSize.xs,
                            )
                          : null,
                      onPressed: () => setState(() => _filter = filter.id),
                    ),
                ],
              ),
              UiSearchInput(
                placeholder: 'Search cards, skins, pets...',
                size: UiInputSize.sm,
                onChanged: (value) => setState(() => _query = value),
              ),
              if (_filter != CardAlbumFilter.pet)
                DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: ui.border)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: UiSpace.s2),
                    child: UiDropdown<String>(
                      compact: true,
                      icon: const FaIcon(
                        FontAwesomeIcons.filter,
                        size: UiIconSize.xs,
                      ),
                      value: _slot,
                      options: [
                        const UiDropdownOption(
                          value: 'all',
                          label: 'All Slots',
                        ),
                        for (final slot in _slotOptions)
                          UiDropdownOption(value: slot.id, label: slot.label),
                      ],
                      onChanged: (value) => setState(() => _slot = value),
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (visible.isEmpty)
          UiCard(
            size: UiCardSize.lg,
            variant: UiCardVariant.standard,
            child: Column(
              spacing: UiSpace.s2,
              children: [
                FaIcon(
                  FontAwesomeIcons.magnifyingGlass,
                  size: UiIconSize.xl2,
                  color: ui.textMuted,
                ),
                UiText(
                  'No matching cards found',
                  size: UiTextSize.sm,
                  weight: UiWeight.bold,
                  color: ui.textHeading,
                ),
                UiText(
                  'Try adjusting your search keywords or filter settings.',
                  align: TextAlign.center,
                  size: UiTextSize.xs,
                  color: ui.textMuted,
                ),
              ],
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final tileWidth = (constraints.maxWidth - UiSpace.s3) / 2;
              return Wrap(
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  for (final card in visible)
                    SizedBox(
                      width: tileWidth,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: CollectibleCardView(
                          card: card,
                          currentCount: treasure.cardCount(card.id),
                          isUnlocked: treasure.isUnlocked(card.id),
                          isInteractive: true,
                          onTap: () => _inspect(card, treasure),
                          size: CollectibleCardSize.sm,
                          animatePet: false,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}
