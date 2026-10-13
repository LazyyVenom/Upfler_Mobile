import 'package:flutter/material.dart';

const avatarOutline = Color(0xFF0c0805);
const avatarWhite = Color(0xFFffffff);
const avatarBlush = Color(0xFFf43f5e);
const avatarEarringGold = Color(0xFFf59e0b);
const avatarEarringShine = Color(0xFFfef08a);
const avatarRed = Color(0xFFdc2626);
const avatarVisorDark = Color(0xFF0f172a);
const avatarVisorBlue = Color(0xFF38bdf8);
const avatarVisorGlare = Color(0xFFe0f2fe);

final class AvatarTonePalette {
  const AvatarTonePalette({
    required this.base,
    required this.shadow,
    required this.highlight,
  });

  final Color base;
  final Color shadow;
  final Color highlight;
}

final class AvatarEyePalette {
  const AvatarEyePalette({required this.iris, required this.pupil});

  final Color iris;
  final Color pupil;
}

final class AvatarHeadwearPalette {
  const AvatarHeadwearPalette({
    required this.base,
    required this.shadow,
    required this.accent,
  });

  final Color base;
  final Color shadow;
  final Color accent;
}

final class AvatarGlassesPalette {
  const AvatarGlassesPalette({
    required this.frame,
    required this.lens,
    required this.glint,
  });

  final Color frame;
  final Color lens;
  final Color glint;
}

final class AvatarBackgroundPalette {
  const AvatarBackgroundPalette({required this.base, required this.accent});

  final Color base;
  final Color accent;
}

final class AvatarShirtPalette {
  const AvatarShirtPalette({
    required this.base,
    required this.shadow,
    required this.collar,
  });

  final Color base;
  final Color shadow;
  final Color collar;
}

const skinPalettes = <String, AvatarTonePalette>{
  'peach': AvatarTonePalette(
    base: Color(0xFFffd8b3),
    shadow: Color(0xFFf0b88d),
    highlight: Color(0xFFffe8d1),
  ),
  'tan': AvatarTonePalette(
    base: Color(0xFFdfa375),
    shadow: Color(0xFFbe7c4e),
    highlight: Color(0xFFebd4b3),
  ),
  'warmBrown': AvatarTonePalette(
    base: Color(0xFFa2653e),
    shadow: Color(0xFF7e4624),
    highlight: Color(0xFFbe8158),
  ),
  'deepBronze': AvatarTonePalette(
    base: Color(0xFF734122),
    shadow: Color(0xFF4a2712),
    highlight: Color(0xFF8d532e),
  ),
  'light': AvatarTonePalette(
    base: Color(0xFFfbe4c8),
    shadow: Color(0xFFe2c09c),
    highlight: Color(0xFFfff3e3),
  ),
};

const hairPalettes = <String, AvatarTonePalette>{
  'brown': AvatarTonePalette(
    base: Color(0xFF6b3e26),
    shadow: Color(0xFF432314),
    highlight: Color(0xFF8e5637),
  ),
  'black': AvatarTonePalette(
    base: Color(0xFF222227),
    shadow: Color(0xFF121215),
    highlight: Color(0xFF42424b),
  ),
  'golden': AvatarTonePalette(
    base: Color(0xFFf5ba31),
    shadow: Color(0xFFc88a10),
    highlight: Color(0xFFfce074),
  ),
  'fireRed': AvatarTonePalette(
    base: Color(0xFFdc2626),
    shadow: Color(0xFF991b1b),
    highlight: Color(0xFFf87171),
  ),
  'emerald': AvatarTonePalette(
    base: Color(0xFF10b981),
    shadow: Color(0xFF047857),
    highlight: Color(0xFF6ee7b7),
  ),
  'silver': AvatarTonePalette(
    base: Color(0xFFcbd5e1),
    shadow: Color(0xFF64748b),
    highlight: Color(0xFFf1f5f9),
  ),
};

const eyePalettes = <String, AvatarEyePalette>{
  'dark': AvatarEyePalette(iris: Color(0xFF2d3748), pupil: Color(0xFF171923)),
  'darkBrown': AvatarEyePalette(
    iris: Color(0xFF542d17),
    pupil: Color(0xFF251308),
  ),
  'oceanBlue': AvatarEyePalette(
    iris: Color(0xFF0284c7),
    pupil: Color(0xFF075985),
  ),
  'amber': AvatarEyePalette(iris: Color(0xFFd97706), pupil: Color(0xFF78350f)),
  'emerald': AvatarEyePalette(
    iris: Color(0xFF059669),
    pupil: Color(0xFF064e3b),
  ),
  'crimson': AvatarEyePalette(
    iris: Color(0xFFe11d48),
    pupil: Color(0xFF881337),
  ),
};

const headwearPalettes = <String, AvatarHeadwearPalette>{
  'red': AvatarHeadwearPalette(
    base: Color(0xFFef4444),
    shadow: Color(0xFF991b1b),
    accent: Color(0xFFffffff),
  ),
  'blue': AvatarHeadwearPalette(
    base: Color(0xFF3b82f6),
    shadow: Color(0xFF1e40af),
    accent: Color(0xFFffffff),
  ),
  'black': AvatarHeadwearPalette(
    base: Color(0xFF334155),
    shadow: Color(0xFF0f172a),
    accent: Color(0xFF94a3b8),
  ),
  'white': AvatarHeadwearPalette(
    base: Color(0xFFe2e8f0),
    shadow: Color(0xFF94a3b8),
    accent: Color(0xFFf8fafc),
  ),
  'gold': AvatarHeadwearPalette(
    base: Color(0xFFf59e0b),
    shadow: Color(0xFFb45309),
    accent: Color(0xFFfef3c7),
  ),
};

const glassesPalettes = <String, AvatarGlassesPalette>{
  'black': AvatarGlassesPalette(
    frame: Color(0xFF0f172a),
    lens: Color(0xFF1e293b),
    glint: Color(0xFF94a3b8),
  ),
  'gold': AvatarGlassesPalette(
    frame: Color(0xFFf59e0b),
    lens: Color(0xFF78350f),
    glint: Color(0xFFfde68a),
  ),
  'neon': AvatarGlassesPalette(
    frame: Color(0xFF06b6d4),
    lens: Color(0xFF0891b2),
    glint: Color(0xFFcffafe),
  ),
  'silver': AvatarGlassesPalette(
    frame: Color(0xFF94a3b8),
    lens: Color(0xFF475569),
    glint: Color(0xFFf8fafc),
  ),
};

const backgroundPalettes = <String, AvatarBackgroundPalette>{
  'emerald': AvatarBackgroundPalette(
    base: Color(0xFF064e3b),
    accent: Color(0xFF059669),
  ),
  'sunset': AvatarBackgroundPalette(
    base: Color(0xFF7c2d12),
    accent: Color(0xFFea580c),
  ),
  'purple': AvatarBackgroundPalette(
    base: Color(0xFF581c87),
    accent: Color(0xFF9333ea),
  ),
  'ocean': AvatarBackgroundPalette(
    base: Color(0xFF075985),
    accent: Color(0xFF0284c7),
  ),
  'dark': AvatarBackgroundPalette(
    base: Color(0xFF18181b),
    accent: Color(0xFF3f3f46),
  ),
  'slate': AvatarBackgroundPalette(
    base: Color(0xFF334155),
    accent: Color(0xFF64748b),
  ),
  'none': AvatarBackgroundPalette(
    base: Color(0x00000000),
    accent: Color(0x00000000),
  ),
};

const shirtPalettes = <String, AvatarShirtPalette>{
  'navy': AvatarShirtPalette(
    base: Color(0xFF2563eb),
    shadow: Color(0xFF1d4ed8),
    collar: Color(0xFF3b82f6),
  ),
  'crimson': AvatarShirtPalette(
    base: Color(0xFFdc2626),
    shadow: Color(0xFFb91c1c),
    collar: Color(0xFFef4444),
  ),
  'charcoal': AvatarShirtPalette(
    base: Color(0xFF27272a),
    shadow: Color(0xFF18181b),
    collar: Color(0xFF3f3f46),
  ),
  'emerald': AvatarShirtPalette(
    base: Color(0xFF059669),
    shadow: Color(0xFF047857),
    collar: Color(0xFF10b981),
  ),
  'purple': AvatarShirtPalette(
    base: Color(0xFF7c3aed),
    shadow: Color(0xFF6d28d9),
    collar: Color(0xFF8b5cf6),
  ),
  'amber': AvatarShirtPalette(
    base: Color(0xFFd97706),
    shadow: Color(0xFFb45309),
    collar: Color(0xFFf59e0b),
  ),
  'white': AvatarShirtPalette(
    base: Color(0xFFf1f5f9),
    shadow: Color(0xFFcbd5e1),
    collar: Color(0xFFffffff),
  ),
  'teal': AvatarShirtPalette(
    base: Color(0xFF0d9488),
    shadow: Color(0xFF0f766e),
    collar: Color(0xFF14b8a6),
  ),
};

const avatarFreeItems = <String, List<String>>{
  'headShape': ['classic', 'round', 'square'],
  'skinTone': ['peach', 'light', 'tan', 'warmBrown'],
  'hairStyle': ['trainer'],
  'hairColor': ['brown'],
  'eyes': ['trainer', 'happy'],
  'eyeColor': ['dark', 'darkBrown', 'oceanBlue'],
  'eyebrows': ['neutral', 'intense', 'raised', 'soft'],
  'mouth': ['smile', 'smirk', 'grin', 'neutral'],
  'facialHair': ['none', 'shaved', 'stubble'],
  'headwear': ['none'],
  'headwearColor': ['red', 'blue', 'black', 'white'],
  'glasses': ['none'],
  'glassesColor': ['black', 'gold', 'silver'],
  'accessory': ['none'],
  'background': ['none', 'emerald', 'ocean', 'dark', 'slate'],
  'aura': ['none'],
};
