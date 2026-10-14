import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';

void refreshAfterRewards(Ref ref) {
  ref
    ..invalidate(xpStatusProvider)
    ..invalidate(xpHistoryProvider)
    ..invalidate(rewardHistoryProvider);
  unawaited(ref.read(petsProvider.notifier).fetchPets());
}

void refreshAfterRewardsFromWidget(WidgetRef ref) {
  ref
    ..invalidate(xpStatusProvider)
    ..invalidate(xpHistoryProvider)
    ..invalidate(rewardHistoryProvider);
  unawaited(ref.read(petsProvider.notifier).fetchPets());
}
