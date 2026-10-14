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
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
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
      _toast(
        '+5 Bond',
        icon: const FaIcon(FontAwesomeIcons.heart, size: UiIconSize.sm),
      );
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
        icon: const FaIcon(FontAwesomeIcons.trophy, size: UiIconSize.sm),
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
    _toast(
      '+5 Bond',
      icon: const FaIcon(FontAwesomeIcons.heart, size: UiIconSize.sm),
    );
    if (action.treats > before) {
      _toast(
        '+1 treat',
        icon: const FaIcon(FontAwesomeIcons.coins, size: UiIconSize.sm),
      );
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
    _toast(
      '+50 Pet XP',
      icon: const FaIcon(FontAwesomeIcons.heart, size: UiIconSize.sm),
    );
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
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s8,
            ),
            children: [
              const UiPageHeader(title: 'Companions & Sanctuary'),
              Wrap(
                spacing: UiSpace.s2,
                runSpacing: UiSpace.s2,
                children: [
                  IntrinsicWidth(
                    child: UiButton(
                      label: 'Treasure Vault',
                      variant: UiButtonVariant.accent,
                      size: UiButtonSize.sm,
                      leftIcon: const FaIcon(
                        FontAwesomeIcons.gem,
                        size: UiIconSize.md,
                      ),
                      onPressed: () => context.go('/treasures'),
                    ),
                  ),
                  UiChip(
                    label: '${state.treats} Treats Available',
                    leadingIcon: FaIcon(
                      FontAwesomeIcons.drumstickBite,
                      size: UiIconSize.sm,
                      color: ui.warning,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: UiSpace.s4),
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
                const SizedBox(height: UiSpace.s6),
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
                const SizedBox(height: UiSpace.s6),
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UiSpace.s12),
      child: UiEmptyState(
        message: loading
            ? 'Loading companions'
            : (error ?? 'No companions yet'),
        variant: UiEmptyStateVariant.compact,
        actionLabel: loading ? null : 'Retry',
        onAction: loading ? null : () => onRetry(),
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
    final twoUp = MediaQuery.sizeOf(context).width >= UiBreakpoint.sm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s3,
      children: [
        UiText(
          'YOUR SANCTUARY ROSTER (${pets.length}/$heading)',
          size: UiTextSize.xs,
          weight: UiWeight.extrabold,
          tracking: UiTracking.wider,
          color: ui.textHeading,
        ),
        UiText(
          'Switch your active companion or adopt new species',
          size: UiTextSize.xs,
          color: ui.textMuted,
        ),
        if (twoUp)
          for (var i = 0; i < tiles.length; i += 2)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: UiSpace.s3,
                children: [
                  Expanded(child: tiles[i]),
                  Expanded(
                    child: i + 1 < tiles.length
                        ? tiles[i + 1]
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            )
        else
          for (final tile in tiles) tile,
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
