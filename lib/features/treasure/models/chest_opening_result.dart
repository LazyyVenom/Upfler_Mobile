import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';

final class DrawnCard {
  const DrawnCard({
    required this.card,
    required this.isNewUnlock,
    required this.previousCount,
    required this.newCount,
  });

  final CollectibleCard card;
  final bool isNewUnlock;
  final int previousCount;
  final int newCount;
}

final class ChestOpeningResult {
  const ChestOpeningResult({
    required this.id,
    required this.tier,
    required this.openedAt,
    required this.drawn,
  });

  final String id;
  final ChestTier tier;
  final DateTime openedAt;
  final List<DrawnCard> drawn;

  List<CollectibleCard> get newUnlocks => [
    for (final entry in drawn)
      if (entry.isNewUnlock) entry.card,
  ];
}
