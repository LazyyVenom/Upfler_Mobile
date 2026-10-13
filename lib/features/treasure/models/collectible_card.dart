enum CardCategory { skin, pet }

final class CollectibleCard {
  const CollectibleCard({
    required this.id,
    required this.name,
    required this.category,
    required this.requiredCount,
    this.slot,
    this.targetValue,
    this.description = '',
    this.perkSummary,
    this.avatarPreview,
    this.petSpecies,
  });

  final String id;
  final String name;
  final CardCategory category;
  final int requiredCount;
  final String? slot;
  final String? targetValue;
  final String description;
  final String? perkSummary;
  final Map<String, String>? avatarPreview;
  final String? petSpecies;

  bool get isPet => category == CardCategory.pet;

  String get slotLabel => slot ?? 'Cosmetic';
}
