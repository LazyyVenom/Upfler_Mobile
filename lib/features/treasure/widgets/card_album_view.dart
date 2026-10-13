import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/features/treasure/widgets/card_inspect_sheet.dart';
import 'package:upfler_mobile/features/treasure/widgets/collectible_card_view.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
      return Text(
        'Loading...',
        style: uiTextStyle(
          context,
          fontSize: 12,
          lineHeight: 16,
          color: ui.textMuted,
        ),
      );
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
      spacing: 16,
      children: [
        UiCard(
          size: UiCardSize.sm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Card Album & Vault',
                      style: uiTextStyle(
                        context,
                        fontSize: 16,
                        lineHeight: 24,
                        color: ui.textHeading,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Text(
                    '$unlockedCount / $total Unlocked ($percent%)',
                    style: uiTextStyle(
                      context,
                      fontSize: 10,
                      lineHeight: 14,
                      color: ui.accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              if (requiredCounts.length == 1)
                Text(
                  'Collect ${requiredCounts.first} cards of any skin or pet to unlock them permanently for your avatar and sanctuary.',
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textMuted,
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Album Completion',
                      style: uiTextStyle(
                        context,
                        fontSize: 11,
                        lineHeight: 16,
                        color: ui.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '$percent%',
                    style: uiTextStyle(
                      context,
                      fontSize: 11,
                      lineHeight: 16,
                      color: ui.accent,
                      fontWeight: FontWeight.w700,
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
            ],
          ),
        ),
        UiCard(
          size: UiCardSize.sm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final filter in filters)
                    UiButton(
                      label: '${filter.label} (${filter.count})',
                      variant: _filter == filter.id
                          ? UiButtonVariant.dark
                          : UiButtonVariant.outline,
                      size: UiButtonSize.xs,
                      leftIcon: filter.id == CardAlbumFilter.skin
                          ? const FaIcon(FontAwesomeIcons.userTie, size: 10)
                          : filter.id == CardAlbumFilter.pet
                          ? const FaIcon(FontAwesomeIcons.paw, size: 10)
                          : null,
                      onPressed: () => setState(() => _filter = filter.id),
                    ),
                ],
              ),
              UiInput(
                hint: 'Search cards, skins, pets...',
                size: UiInputSize.sm,
                onChanged: (value) => setState(() => _query = value),
                prefix: const FaIcon(
                  FontAwesomeIcons.magnifyingGlass,
                  size: 12,
                ),
              ),
              if (_filter != CardAlbumFilter.pet)
                UiDropdown<String>(
                  compact: true,
                  icon: const FaIcon(FontAwesomeIcons.filter, size: 10),
                  value: _slot,
                  options: [
                    const UiDropdownOption(value: 'all', label: 'All Slots'),
                    for (final slot in _slotOptions)
                      UiDropdownOption(value: slot.id, label: slot.label),
                  ],
                  onChanged: (value) => setState(() => _slot = value),
                ),
            ],
          ),
        ),
        if (visible.isEmpty)
          UiCard(
            size: UiCardSize.lg,
            variant: UiCardVariant.standard,
            child: Column(
              spacing: 8,
              children: [
                FaIcon(
                  FontAwesomeIcons.magnifyingGlass,
                  size: 24,
                  color: ui.textMuted,
                ),
                Text(
                  'No matching cards found',
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 20,
                    color: ui.textHeading,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Try adjusting your search keywords or filter settings.',
                  textAlign: TextAlign.center,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textMuted,
                  ),
                ),
              ],
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final tileWidth = (constraints.maxWidth - 12) / 2;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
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
