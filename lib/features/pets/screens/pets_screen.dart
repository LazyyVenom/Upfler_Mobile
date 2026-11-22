import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/pets/models/adopt_method.dart';
import 'package:upfler_mobile/features/pets/models/pet.dart';
import 'package:upfler_mobile/features/pets/models/pet_action.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/models/pet_species.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_primary_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_roster_card.dart';
import 'package:upfler_mobile/features/pets/widgets/pets_header_actions.dart';
import 'package:upfler_mobile/features/pets/widgets/pets_info_panels.dart';
import 'package:upfler_mobile/features/pets/widgets/species_adopt_card.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_reward_burst.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class PetsScreen extends ConsumerStatefulWidget {
  const PetsScreen({super.key});

  @override
  ConsumerState<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends ConsumerState<PetsScreen> {
  static const _happyDuration = Duration(milliseconds: 1920);
  static const _eatingDuration = Duration(milliseconds: 2640);

  static const _bondItem = UiRewardBurstItem(
    icon: FontAwesomeIcons.heart,
    label: '+5 Bond',
  );

  final _primaryKey = GlobalKey();
  ({String petId, PetAnim anim})? _anim;
  Timer? _animTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _load();
      }
    });
  }

  @override
  void dispose() {
    _animTimer?.cancel();
    super.dispose();
  }

  void _play(String petId, PetAnim anim, Duration duration) {
    _animTimer?.cancel();
    setState(() => _anim = (petId: petId, anim: anim));
    _animTimer = Timer(duration, () {
      if (mounted) {
        setState(() => _anim = null);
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
      _play(visit.pet.id, PetAnim.happy, _happyDuration);
      _burst([_bondItem], visit);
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

  void _burst(List<UiRewardBurstItem> items, PetAction action) {
    UiRewardBurst.show(
      _primaryKey.currentContext ?? context,
      items: [
        ...items,
        if (action.leveledUp)
          UiRewardBurstItem(
            icon: FontAwesomeIcons.trophy,
            label: 'Level ${action.pet.level}',
          ),
      ],
      emphasized: action.leveledUp,
    );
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
    _play(pet.id, PetAnim.happy, _happyDuration);
    _burst([
      _bondItem,
      if (action.treats > before)
        const UiRewardBurstItem(icon: FontAwesomeIcons.coins, label: '+1'),
    ], action);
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
    _play(pet.id, PetAnim.eating, _eatingDuration);
    _burst([
      const UiRewardBurstItem(icon: FontAwesomeIcons.bolt, label: '+50 Pet XP'),
    ], action);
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
    if (pet == null) {
      _toastError();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(petsProvider);
    final treasure = ref.watch(treasureProvider);
    final primary = state.primary;

    return UiPage(
      appBar: const UiAppBar(title: 'Companions'),
      onRefresh: _load,
      body: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s2,
          UiSpace.s4,
          UiSpace.s8,
        ),
        children: [
          PetsHeaderActions(treats: state.treats),
          const SizedBox(height: UiSpace.s4),
          if (primary == null && state.loading)
            const UiSkeletonBlock(rows: 2, rowHeight: 140)
          else if (primary == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: UiSpace.s6),
              child: UiEmptyState(
                message: state.error ?? 'No companions yet',
                description: state.error == null
                    ? 'Your companion will appear here once it hatches.'
                    : null,
                icon: state.error == null
                    ? FontAwesomeIcons.paw
                    : FontAwesomeIcons.triangleExclamation,
                actionLabel: 'Retry',
                onAction: _load,
              ),
            )
          else ...[
            PetPrimaryCard(
              key: _primaryKey,
              pet: primary,
              species: _speciesFor(state.species, primary.speciesId),
              treats: state.treats,
              now: ref.watch(clockProvider)(),
              anim: _anim?.petId == primary.id ? _anim?.anim : null,
              onBond: () => _bond(primary),
              onFeed: () => _feed(primary),
              onRename: (nickname) => _rename(primary, nickname),
              quote: state.quote,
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
        ...tiles,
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
