import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/treasure/data/treasure_card_meta.dart';
import 'package:upfler_mobile/features/treasure/data/treasure_repository.dart';
import 'package:upfler_mobile/features/treasure/models/catalog.dart';
import 'package:upfler_mobile/features/treasure/models/chest_opening.dart';
import 'package:upfler_mobile/features/treasure/models/chest_opening_result.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';

final class TreasureStats {
  const TreasureStats({
    required this.totalChestsOpened,
    required this.totalCardsCollected,
  });

  final int totalChestsOpened;
  final int totalCardsCollected;
}

final class TreasureState {
  const TreasureState({
    this.chestCounts = const {},
    this.cardCounts = const {},
    this.unlockedCardIds = const [],
    this.stats = const TreasureStats(
      totalChestsOpened: 0,
      totalCardsCollected: 0,
    ),
    this.canClaimDaily = false,
    this.cards = const [],
    this.chestCardCounts = const {},
    this.catalogLoaded = false,
    this.history = const [],
    this.claiming = false,
    this.loading = false,
    this.loaded = false,
    this.error,
  });

  final Map<String, int> chestCounts;
  final Map<String, int> cardCounts;
  final List<String> unlockedCardIds;
  final TreasureStats stats;
  final bool canClaimDaily;
  final List<CollectibleCard> cards;
  final Map<ChestTier, int> chestCardCounts;
  final bool catalogLoaded;
  final List<ChestOpeningResult> history;
  final bool claiming;
  final bool loading;
  final bool loaded;
  final String? error;

  int chestCount(ChestTier tier) => chestCounts[tier.name.toUpperCase()] ?? 0;

  int cardCount(String cardId) => cardCounts[cardId] ?? 0;

  bool isUnlocked(String cardId) => unlockedCardIds.contains(cardId);

  TreasureState copyWith({
    Map<String, int>? chestCounts,
    Map<String, int>? cardCounts,
    List<String>? unlockedCardIds,
    TreasureStats? stats,
    bool? canClaimDaily,
    List<CollectibleCard>? cards,
    Map<ChestTier, int>? chestCardCounts,
    bool? catalogLoaded,
    List<ChestOpeningResult>? history,
    bool? claiming,
    bool? loading,
    bool? loaded,
    String? error,
    bool clearError = false,
  }) {
    return TreasureState(
      chestCounts: chestCounts ?? this.chestCounts,
      cardCounts: cardCounts ?? this.cardCounts,
      unlockedCardIds: unlockedCardIds ?? this.unlockedCardIds,
      stats: stats ?? this.stats,
      canClaimDaily: canClaimDaily ?? this.canClaimDaily,
      cards: cards ?? this.cards,
      chestCardCounts: chestCardCounts ?? this.chestCardCounts,
      catalogLoaded: catalogLoaded ?? this.catalogLoaded,
      history: history ?? this.history,
      claiming: claiming ?? this.claiming,
      loading: loading ?? this.loading,
      loaded: loaded ?? this.loaded,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

CollectibleCard _cardFromCatalog(CatalogCard card) {
  final meta = treasureCardMeta[card.id];
  final base = fallbackCollectibleCard(card.id);
  return CollectibleCard(
    id: card.id,
    name: card.name,
    category: card.category.toLowerCase() == 'pet'
        ? CardCategory.pet
        : CardCategory.skin,
    requiredCount: card.requiredCount,
    slot: card.slot ?? base.slot,
    targetValue: card.targetValue ?? base.targetValue,
    description: meta?.description ?? '',
    perkSummary: meta?.perkSummary,
    petSpecies: meta?.petSpecies,
    avatarPreview: meta?.avatarPreview,
  );
}

CollectibleCard resolveCollectibleCard(List<CollectibleCard> cards, String id) {
  for (final card in cards) {
    if (card.id == id) {
      return card;
    }
  }
  final meta = treasureCardMeta[id];
  final base = fallbackCollectibleCard(id);
  if (meta == null) {
    return base;
  }
  return CollectibleCard(
    id: id,
    name: base.name,
    category: base.category,
    requiredCount: base.requiredCount,
    slot: base.slot,
    targetValue: base.targetValue,
    description: meta.description,
    perkSummary: meta.perkSummary,
    petSpecies: meta.petSpecies,
    avatarPreview: meta.avatarPreview,
  );
}

ChestOpeningResult _openingResult(
  ChestOpening opening,
  List<CollectibleCard> cards,
) {
  return ChestOpeningResult(
    id: opening.id,
    tier: opening.tier,
    openedAt: opening.openedAt,
    drawn: [
      for (final drop in opening.drops)
        DrawnCard(
          card: resolveCollectibleCard(cards, drop.cardId),
          isNewUnlock: drop.isNewUnlock,
          previousCount: drop.count > 0 ? drop.count - 1 : 0,
          newCount: drop.count,
        ),
    ],
  );
}

final class TreasureController extends Notifier<TreasureState> {
  int _fetchSeq = 0;

  TreasureRepository get _repo => ref.read(treasureRepositoryProvider);

  bool _stillSignedInAs(String? username) =>
      ref.read(currentUsernameProvider) == username;

  @override
  TreasureState build() {
    ref.watch(currentUsernameProvider);
    _fetchSeq += 1;
    return const TreasureState();
  }

  Future<void> fetchTreasure() async {
    final username = ref.read(currentUsernameProvider);
    final seq = ++_fetchSeq;
    state = state.copyWith(loading: true);
    try {
      final data = await _repo.fetchMe();
      if (seq != _fetchSeq || !_stillSignedInAs(username)) {
        return;
      }
      state = state.copyWith(
        chestCounts: data.chestCounts,
        cardCounts: data.cardCounts,
        unlockedCardIds: data.unlockedCardIds,
        stats: TreasureStats(
          totalChestsOpened: data.stats.totalChestsOpened,
          totalCardsCollected: data.stats.totalCardsCollected,
        ),
        canClaimDaily: data.canClaimDaily,
        loading: false,
        loaded: true,
        clearError: true,
      );
    } on Object catch (error) {
      if (seq != _fetchSeq ||
          !_stillSignedInAs(username) ||
          isCancelled(error)) {
        return;
      }
      state = state.copyWith(
        loading: false,
        loaded: true,
        error: apiErrorMessage(error, 'Could not load treasure'),
      );
    }
  }

  Future<void> fetchCatalog() async {
    if (state.catalogLoaded) {
      return;
    }
    final username = ref.read(currentUsernameProvider);
    try {
      final data = await _repo.fetchCatalog();
      if (!_stillSignedInAs(username)) {
        return;
      }
      state = state.copyWith(
        cards: [for (final card in data.cards) _cardFromCatalog(card)],
        chestCardCounts: {
          for (final chest in data.chests)
            chest.tier: chest.skinCards + chest.petCards,
        },
        catalogLoaded: true,
      );
    } on Object catch (error) {
      if (!_stillSignedInAs(username) || isCancelled(error)) {
        return;
      }
      state = state.copyWith(
        error: apiErrorMessage(error, 'Could not load card catalog'),
      );
    }
  }

  Future<void> fetchHistory() async {
    final username = ref.read(currentUsernameProvider);
    try {
      final openings = await _repo.fetchHistory();
      if (!_stillSignedInAs(username)) {
        return;
      }
      state = state.copyWith(
        history: [
          for (final opening in openings) _openingResult(opening, state.cards),
        ],
      );
    } on Object {
      return;
    }
  }

  Future<ChestOpeningResult?> openChest(ChestTier tier) async {
    final username = ref.read(currentUsernameProvider);
    state = state.copyWith(clearError: true);
    final ChestOpening opening;
    try {
      opening = await _repo.openChest(tier);
    } on Object catch (error) {
      if (_stillSignedInAs(username) && !isCancelled(error)) {
        state = state.copyWith(
          error: apiErrorMessage(error, 'Could not open chest'),
        );
      }
      return null;
    }
    if (!_stillSignedInAs(username)) {
      return null;
    }
    final result = _openingResult(opening, state.cards);
    await fetchTreasure();
    await fetchHistory();
    return result;
  }

  Future<ChestTier?> claimDaily() async {
    if (state.claiming) {
      return null;
    }
    final username = ref.read(currentUsernameProvider);
    state = state.copyWith(claiming: true);
    try {
      final claim = await _repo.claimDaily();
      if (!_stillSignedInAs(username)) {
        return null;
      }
      state = state.copyWith(canClaimDaily: false, clearError: true);
      return claim.tier;
    } on Object catch (error) {
      if (_stillSignedInAs(username) && !isCancelled(error)) {
        state = state.copyWith(
          error: apiErrorMessage(error, 'Could not claim daily chest'),
        );
      }
      return null;
    } finally {
      if (_stillSignedInAs(username)) {
        state = state.copyWith(claiming: false);
        await fetchTreasure();
      }
    }
  }
}

final treasureProvider = NotifierProvider<TreasureController, TreasureState>(
  TreasureController.new,
);
