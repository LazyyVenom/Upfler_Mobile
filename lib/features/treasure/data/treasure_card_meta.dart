import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';

const treasureRequiredCardsPerUnlock = 4;

final class TreasureCardMeta {
  const TreasureCardMeta({
    required this.description,
    this.perkSummary,
    this.petSpecies,
    this.avatarPreview,
  });

  final String description;
  final String? perkSummary;
  final String? petSpecies;
  final Map<String, String>? avatarPreview;
}

CollectibleCard fallbackCollectibleCard(String id) {
  final colon = id.indexOf(':');
  if (colon >= 0) {
    final slot = id.substring(0, colon);
    final value = id.substring(colon + 1);
    return CollectibleCard(
      id: id,
      name: id,
      category: CardCategory.skin,
      requiredCount: treasureRequiredCardsPerUnlock,
      slot: slot,
      targetValue: value,
    );
  }
  return CollectibleCard(
    id: id,
    name: id,
    category: CardCategory.pet,
    requiredCount: treasureRequiredCardsPerUnlock,
    targetValue: id.replaceFirst(RegExp('^pet_'), ''),
  );
}

const treasureCardMeta = <String, TreasureCardMeta>{
  'pet_dragon': TreasureCardMeta(
    description: 'An ancient serpentine dragon summoned through unwavering discipline. Grants soaring vitality and celestial aura.',
    petSpecies: 'dragon',
  ),
  'pet_owl': TreasureCardMeta(
    description: 'A wise cosmic owl that absorbs starlight wisdom during deep reflection sessions and evening learning.',
    petSpecies: 'owl',
  ),
  'aura:sparkles': TreasureCardMeta(
    description:
        'Cosmic starlight particles swirling gracefully around your avatar.',
    perkSummary: 'Permanent Starlight Aura Visual Effect',
    avatarPreview: <String, String>{'aura': 'sparkles'},
  ),
  'accessory:blush': TreasureCardMeta(
    description:
        'Delicate peach blush pixels adding warmth to your expressions.',
    avatarPreview: <String, String>{'accessory': 'blush'},
  ),
  'accessory:earring': TreasureCardMeta(
    description: 'Polished metallic gold stud for stylish edge.',
    avatarPreview: <String, String>{'accessory': 'earring'},
  ),
  'facialHair:lightBeard': TreasureCardMeta(
    description:
        'Cleanly contoured designer stubble beard that hugs the jawline.',
    avatarPreview: <String, String>{'facialHair': 'lightBeard'},
  ),
  'glasses:vrVisor': TreasureCardMeta(
    description:
        'High-tech cyberspace headset with glowing cyan neon HUD telemetry.',
    avatarPreview: <String, String>{
      'glasses': 'vrVisor',
      'glassesColor': 'neon',
    },
  ),
  'glasses:retroRound': TreasureCardMeta(
    description: 'Vintage gold-rimmed circular spectacles favored by scholars and inventors.',
    avatarPreview: <String, String>{
      'glasses': 'retroRound',
      'glassesColor': 'gold',
    },
  ),
  'glasses:pixelShades': TreasureCardMeta(
    description: 'Iconic dark sunglasses with sharp pixel staircases.',
    avatarPreview: <String, String>{
      'glasses': 'pixelShades',
      'glassesColor': 'black',
    },
  ),
  'headwear:headphones': TreasureCardMeta(
    description: 'Over-ear hi-fi studio cans with glowing bass earcups.',
    avatarPreview: <String, String>{
      'headwear': 'headphones',
      'headwearColor': 'black',
    },
  ),
  'headwear:bandana': TreasureCardMeta(
    description: 'A battle-ready crimson ninja headband tied tight.',
    avatarPreview: <String, String>{
      'headwear': 'bandana',
      'headwearColor': 'red',
    },
  ),
  'headwear:beanie': TreasureCardMeta(
    description:
        'Cozy knit beanie for comfortable chill late-night coding sessions.',
    avatarPreview: <String, String>{
      'headwear': 'beanie',
      'headwearColor': 'blue',
    },
  ),
  'headwear:trainerCap': TreasureCardMeta(
    description: 'The iconic forward-facing cap of seasoned champion trainers.',
    avatarPreview: <String, String>{
      'headwear': 'trainerCap',
      'headwearColor': 'red',
    },
  ),
  'hairStyle:spiky': TreasureCardMeta(
    description: 'Dynamic gravity-defying spiky anime tufts.',
    avatarPreview: <String, String>{'hairStyle': 'spiky'},
  ),
  'hairStyle:messy': TreasureCardMeta(
    description: 'Effortlessly stylish voluminous windswept locks.',
    avatarPreview: <String, String>{'hairStyle': 'messy'},
  ),
  'hairStyle:sidePart': TreasureCardMeta(
    description: 'Crisply combed side parted aesthetic for clean focus.',
    avatarPreview: <String, String>{'hairStyle': 'sidePart'},
  ),
  'hairStyle:curly': TreasureCardMeta(
    description: 'Thick textured pixel ringlets bursting with personality.',
    avatarPreview: <String, String>{'hairStyle': 'curly'},
  ),
  'hairStyle:buzz': TreasureCardMeta(
    description: 'Minimalist cropped buzz cut for sharp discipline.',
    avatarPreview: <String, String>{'hairStyle': 'buzz'},
  ),
  'hairColor:silver': TreasureCardMeta(
    description: 'Shimmering metallic platinum silver locks with divine glint.',
    avatarPreview: <String, String>{'hairColor': 'silver'},
  ),
  'hairColor:fireRed': TreasureCardMeta(
    description: 'Intense blazing ruby dye radiating passionate fire energy.',
    avatarPreview: <String, String>{'hairColor': 'fireRed'},
  ),
  'hairColor:emerald': TreasureCardMeta(
    description: 'Vivid neon green matrix pigment.',
    avatarPreview: <String, String>{'hairColor': 'emerald'},
  ),
  'hairColor:golden': TreasureCardMeta(
    description: 'Super Saiyan energized radiant gold dye.',
    avatarPreview: <String, String>{'hairColor': 'golden'},
  ),
  'hairColor:black': TreasureCardMeta(
    description: 'Deep midnight obsidian black hair dye.',
    avatarPreview: <String, String>{'hairColor': 'black'},
  ),
  'eyes:wink': TreasureCardMeta(
    description: 'A charismatic one-eye wink with subtle eye sparkle.',
    avatarPreview: <String, String>{'eyes': 'wink'},
  ),
  'eyes:focused': TreasureCardMeta(
    description: 'Laser-focused piercing gaze for deep work flow states.',
    avatarPreview: <String, String>{'eyes': 'focused'},
  ),
  'eyes:cool': TreasureCardMeta(
    description: 'Calm, composed half-lidded gaze unbothered by distractions.',
    avatarPreview: <String, String>{'eyes': 'cool'},
  ),
  'eyeColor:crimson': TreasureCardMeta(
    description: 'Mystical ruby red irises that gleam like dragon eyes.',
    avatarPreview: <String, String>{'eyeColor': 'crimson'},
  ),
  'eyeColor:emerald': TreasureCardMeta(
    description: 'Luminous emerald green eyes shining with vital wisdom.',
    avatarPreview: <String, String>{'eyeColor': 'emerald'},
  ),
  'eyeColor:amber': TreasureCardMeta(
    description: 'Warm golden honey irises with intense clarity.',
    avatarPreview: <String, String>{'eyeColor': 'amber'},
  ),
  'facialHair:beard': TreasureCardMeta(
    description: 'A distinguished full beard symbolizing years of mastery.',
    avatarPreview: <String, String>{'facialHair': 'beard'},
  ),
  'facialHair:mustache': TreasureCardMeta(
    description: 'A crisp retro mustache groomed with precision.',
    avatarPreview: <String, String>{'facialHair': 'mustache'},
  ),
  'skinTone:deepBronze': TreasureCardMeta(
    description:
        'Warm, radiant rich bronze skin tone with polished highlights.',
    avatarPreview: <String, String>{'skinTone': 'deepBronze'},
  ),
  'background:purple': TreasureCardMeta(
    description: 'Deep violet cosmic interstellar nebula badge background.',
    avatarPreview: <String, String>{
      'background': 'purple',
      'bgColor': '#581c87',
    },
  ),
  'background:sunset': TreasureCardMeta(
    description: 'Vibrant neon orange sunset horizon background.',
    avatarPreview: <String, String>{
      'background': 'sunset',
      'bgColor': '#7c2d12',
    },
  ),
};
