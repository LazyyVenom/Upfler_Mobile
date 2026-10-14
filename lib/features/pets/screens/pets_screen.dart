import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/pets/models/adopt_method.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_action.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_primary_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_roster_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pets_info_panels.dart';
import 'package:upfler_mobile/features/pets/widgets/species_adopt_card.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class PetsScreen extends ConsumerStatefulWidget {
  const PetsScreen({super.key});

  @override
  ConsumerState<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends ConsumerState<PetsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _load();
      }
    });
  }

  Future<void> _load() async {
    final pets = ref.read(petsProvider.notifier);
    final treasure = ref.read(treasureProvider.notifier);
    await Future.wait([
      pets.fetchSpecies(),
      treasure.fetchTreasure(),
      treasure.fetchCatalog(),
      pets.fetchPets(),
    ]);
    if (!mounted) {
      return;
    }
    final visit = await pets.recordDailyVisit();
    if (mounted && visit != null && visit.rewarded) {
      _toast('+5 Bond', icon: const FaIcon(FontAwesomeIcons.heart, size: 12));
      _notifyLevel(visit);
    }
  }

  void _toast(String text, {Widget? icon}) {
    UiToast.of(context).push(text: text, icon: icon);
  }

  void _toastError() {
    final message = ref.read(petsProvider).error;
    if (message != null) {
      _toast(message);
    }
  }

  void _notifyLevel(PetAction action) {
    if (action.leveledUp) {
      _toast(
        'Level ${action.pet.level}',
        icon: const FaIcon(FontAwesomeIcons.trophy, size: 12),
      );
    }
  }

  Future<void> _bond(Pet pet) async {
    final before = ref.read(petsProvider).treats;
    final action = await ref.read(petsProvider.notifier).interact(pet.id);
    if (!mounted) {
      return;
    }
    if (action == null) {
      _toastError();
      return;
    }
    if (!action.rewarded) {
      _toast('Resting, try again later');
      return;
    }
    _toast('+5 Bond', icon: const FaIcon(FontAwesomeIcons.heart, size: 12));
    if (action.treats > before) {
      _toast('+1 treat', icon: const FaIcon(FontAwesomeIcons.coins, size: 12));
    }
    _notifyLevel(action);
  }

  Future<void> _feed(Pet pet) async {
    final state = ref.read(petsProvider);
    if (state.treats <= 0 || pet.vitality >= 100) {
      return;
    }
    final action = await ref.read(petsProvider.notifier).feed(pet.id);
    if (!mounted) {
      return;
    }
    if (action == null) {
      _toastError();
      return;
    }
    _toast('+50 Pet XP', icon: const FaIcon(FontAwesomeIcons.heart, size: 12));
    _notifyLevel(action);
  }

  Future<void> _makePrimary(Pet pet) async {
    final ok = await ref.read(petsProvider.notifier).setPrimary(pet.id);
    if (mounted && !ok) {
      _toastError();
    }
  }

  Future<void> _rename(Pet pet, String nickname) async {
    final ok = await ref.read(petsProvider.notifier).rename(pet.id, nickname);
    if (mounted && !ok) {
      _toastError();
    }
  }

  Future<void> _adopt(PetSpecies species, AdoptMethod method) async {
    final pet = await ref
        .read(petsProvider.notifier)
        .adopt(speciesId: species.id, method: method);
    if (!mounted) {
      return;
    }
    if (pet != null) {
      _toast('Welcome, ${pet.nickname}');
    } else {
      _toastError();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(petsProvider);
    final treasure = ref.watch(treasureProvider);
    final primary = state.primary;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: _load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              UiPageHeader(
                title: 'Companions & Sanctuary',
                actions: [
                  UiButton(
                    label: 'Treasure Vault',
                    variant: UiButtonVariant.accent,
                    size: UiButtonSize.sm,
                    leftIcon: const FaIcon(FontAwesomeIcons.gem, size: 12),
                    onPressed: () => context.go('/treasures'),
                  ),
                  _TreatsChip(treats: state.treats),
                ],
              ),
              const SizedBox(height: 16),
              if (primary == null)
                _NoPetsState(
                  loading: state.loading,
                  error: state.error,
                  onRetry: _load,
                )
              else ...[
                PetPrimaryCard(
                  pet: primary,
                  species: _speciesFor(state.species, primary.speciesId),
                  treats: state.treats,
                  now: DateTime.now(),
                  onBond: () => _bond(primary),
                  onFeed: () => _feed(primary),
                  onRename: (nickname) => _rename(primary, nickname),
                ),
                const SizedBox(height: 24),
                _RosterSection(
                  pets: state.pets,
                  species: state.species,
                  treats: state.treats,
                  cards: treasure.cards,
                  cardCounts: treasure.cardCounts,
                  onMakePrimary: _makePrimary,
                  onSummon: (species) => _adopt(species, AdoptMethod.cards),
                  onAdoptWithTreats: (species) =>
                      _adopt(species, AdoptMethod.treats),
                ),
                const SizedBox(height: 24),
              ],
              const PetsInfoPanels(),
            ],
          ),
        ),
      ),
    );
  }

  PetSpecies? _speciesFor(List<PetSpecies> species, String id) {
    for (final meta in species) {
      if (meta.id == id) {
        return meta;
      }
    }
    return null;
  }
}

class _TreatsChip extends StatelessWidget {
  const _TreatsChip({required this.treats});

  final int treats;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(FontAwesomeIcons.drumstickBite, size: 13, color: ui.warning),
          const SizedBox(width: 6),
          Text(
            '$treats Treats Available',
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
    );
  }
}

class _NoPetsState extends StatelessWidget {
  const _NoPetsState({
    required this.loading,
    required this.error,
    required this.onRetry,
  });

  final bool loading;
  final String? error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        spacing: 12,
        children: [
          Text(
            loading ? 'Loading companions' : (error ?? 'No companions yet'),
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
          if (!loading)
            UiButton(
              label: 'Retry',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              onPressed: () => onRetry(),
            ),
        ],
      ),
    );
  }
}

class _RosterSection extends StatelessWidget {
  const _RosterSection({
    required this.pets,
    required this.species,
    required this.treats,
    required this.cards,
    required this.cardCounts,
    required this.onMakePrimary,
    required this.onSummon,
    required this.onAdoptWithTreats,
  });

  final List<Pet> pets;
  final List<PetSpecies> species;
  final int treats;
  final List<CollectibleCard> cards;
  final Map<String, int> cardCounts;
  final ValueChanged<Pet> onMakePrimary;
  final ValueChanged<PetSpecies> onSummon;
  final ValueChanged<PetSpecies> onAdoptWithTreats;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final unowned = [
      for (final meta in species)
        if (!pets.any((pet) => pet.speciesId == meta.id)) meta,
    ];
    final tiles = <Widget>[
      for (final pet in pets)
        PetRosterCard(pet: pet, onMakePrimary: () => onMakePrimary(pet)),
      for (final meta in unowned)
        SpeciesAdoptCard(
          species: meta,
          treats: treats,
          cardsOwned: meta.unlockCardId == null
              ? 0
              : (cardCounts[meta.unlockCardId] ?? 0),
          cardsRequired: _requiredFor(meta.unlockCardId),
          onSummon: () => onSummon(meta),
          onAdoptWithTreats: () => onAdoptWithTreats(meta),
        ),
    ];
    final heading = species.isEmpty ? pets.length : species.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(
          'YOUR SANCTUARY ROSTER (${pets.length}/$heading)',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textHeading,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
        Text(
          'Switch your active companion or adopt new species',
          style: uiTextStyle(
            context,
            fontSize: 12,
            lineHeight: 16,
            color: ui.textMuted,
          ),
        ),
        for (var i = 0; i < tiles.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Expanded(child: tiles[i]),
                Expanded(
                  child: i + 1 < tiles.length
                      ? tiles[i + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }

  int? _requiredFor(String? cardId) {
    if (cardId == null) {
      return null;
    }
    for (final card in cards) {
      if (card.id == cardId) {
        return card.requiredCount;
      }
    }
    return null;
  }
}
