Map<String, dynamic> petJson({
  String id = 'pet-ember',
  String speciesId = 'fox',
  String nickname = 'Ember',
  bool isPrimary = true,
  int level = 3,
  int xp = 40,
  int vitality = 60,
  int bondPoints = 10,
  int wisdomPoints = 2,
  int spiritPoints = 1,
  String? lastInteractedAt,
}) => {
  'id': id,
  'species_id': speciesId,
  'nickname': nickname,
  'is_primary': isPrimary,
  'level': level,
  'xp': xp,
  'vitality': vitality,
  'bond_points': bondPoints,
  'wisdom_points': wisdomPoints,
  'spirit_points': spiritPoints,
  'last_fed_at': null,
  'last_interacted_at': lastInteractedAt,
  'unlocked_at': '2026-01-01T00:00:00Z',
};

Map<String, dynamic> petsMeJson({
  List<Map<String, dynamic>>? pets,
  int treats = 5,
  bool visitedToday = true,
  Map<String, dynamic>? quote,
}) => {
  'pets': pets ?? [petJson()],
  'treats': treats,
  'visited_today': visitedToday,
  'quote': quote,
};

Map<String, dynamic> petSpeciesJson({
  String id = 'fox',
  String name = 'Fox',
  bool starterAvailable = true,
  bool isUnlocked = true,
  String? unlockCardId,
}) => {
  'id': id,
  'name': name,
  'title': 'Swift Ember',
  'description': 'A quick companion.',
  'perk': null,
  'starter_available': starterAvailable,
  'unlock_card_id': unlockCardId,
  'is_unlocked': isUnlocked,
};

Map<String, dynamic> petActionJson({
  Map<String, dynamic>? pet,
  int treats = 4,
  bool rewarded = true,
  bool leveledUp = false,
}) => {
  'pet': pet ?? petJson(),
  'treats': treats,
  'rewarded': rewarded,
  'leveled_up': leveledUp,
};

Map<String, dynamic> quoteJson({
  String id = 'quote-1',
  String text = 'Well begun is half done.',
  String? author = 'Aristotle',
  String category = 'WISDOM',
}) => {'id': id, 'text': text, 'author': author, 'category': category};

Map<String, dynamic> petQuoteJson({
  Map<String, dynamic>? quote,
  bool withQuote = true,
  bool withPet = true,
}) => {
  'quote': withQuote ? (quote ?? quoteJson()) : null,
  'pet': withPet
      ? {
          'id': 'pet-ember',
          'nickname': 'Ember',
          'species_id': 'fox',
          'level': 3,
        }
      : null,
};
