Map<String, dynamic> treasureMeJson({
  Map<String, int>? chestCounts,
  Map<String, int>? cardCounts,
  List<String>? unlockedCardIds,
  bool canClaimDaily = true,
}) => {
  'chest_counts': chestCounts ?? {'WOODEN': 2, 'IRON': 0, 'GOLD': 1},
  'card_counts': cardCounts ?? {'accessory:blush': 4, 'pet_owl': 1},
  'unlocked_card_ids': unlockedCardIds ?? ['accessory:blush'],
  'stats': {'total_chests_opened': 7, 'total_cards_collected': 21},
  'can_claim_daily': canClaimDaily,
};

Map<String, dynamic> treasureCatalogJson() => {
  'chests': [
    {'tier': 'WOODEN', 'skin_cards': 3, 'pet_cards': 1},
    {'tier': 'IRON', 'skin_cards': 3, 'pet_cards': 1},
    {'tier': 'GOLD', 'skin_cards': 3, 'pet_cards': 2},
  ],
  'cards': [
    {
      'id': 'accessory:blush',
      'name': 'Rosy Anime Blush',
      'category': 'SKIN',
      'slot': 'accessory',
      'target_value': 'blush',
      'required_count': 4,
    },
    {
      'id': 'pet_owl',
      'name': 'Astral Owl Card',
      'category': 'PET',
      'slot': null,
      'target_value': 'owl',
      'required_count': 4,
    },
  ],
};

Map<String, dynamic> chestOpeningJson({
  String id = 'open-1',
  String tier = 'WOODEN',
}) => {
  'id': id,
  'tier': tier,
  'drops': [
    {'card_id': 'accessory:blush', 'count': 4, 'is_new_unlock': true},
    {'card_id': 'pet_owl', 'count': 1, 'is_new_unlock': false},
  ],
  'opened_at': '2026-10-14T08:00:00Z',
};
