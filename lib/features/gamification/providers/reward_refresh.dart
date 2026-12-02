import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pet_reaction_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';

void refreshAfterRewards(Ref ref, RewardSummary? rewards) {
  ref.invalidate(petQuoteProvider);
  final pets = ref.read(petsProvider.notifier);
  unawaited(pets.fetchPets());
  if (rewards?.leveledUp ?? false) {
    unawaited(pets.fetchSpecies());
  }
  if ((rewards?.petXp ?? 0) > 0) {
    ref.read(petReactionProvider.notifier).react();
  }
}

void refreshAfterRewardsFromWidget(WidgetRef ref, RewardSummary? rewards) {
  ref.invalidate(petQuoteProvider);
  final pets = ref.read(petsProvider.notifier);
  unawaited(pets.fetchPets());
  if (rewards?.leveledUp ?? false) {
    unawaited(pets.fetchSpecies());
  }
  if ((rewards?.petXp ?? 0) > 0) {
    ref.read(petReactionProvider.notifier).react();
  }
}
