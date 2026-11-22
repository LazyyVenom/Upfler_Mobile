import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';

enum PetTone { dark, primary, secondary, light, accent, aura }

typedef PixelPoint = ({int x, int y});

typedef PixelSpan = ({int x, int y, int w});

sealed class PixelPart {
  const PixelPart();
}

final class PixelRect extends PixelPart {
  const PixelRect.tone(
    this.x,
    this.y,
    this.w,
    this.h,
    this.tone, {
    this.opacity = 1,
  }) : argb = null;

  const PixelRect.hex(
    this.x,
    this.y,
    this.w,
    this.h,
    this.argb, {
    this.opacity = 1,
  }) : tone = null;

  final int x;
  final int y;
  final int w;
  final int h;
  final PetTone? tone;
  final int? argb;
  final double opacity;
}

final class PixelEye extends PixelPart {
  const PixelEye(this.x, this.y, this.argb);

  final int x;
  final int y;
  final int argb;
}

const _toneKeys = {
  'o': PetTone.dark,
  'p': PetTone.primary,
  's': PetTone.secondary,
  'a': PetTone.accent,
  'l': PetTone.light,
  'u': PetTone.aura,
};

final class PixelSprite {
  const PixelSprite(
    this.parts, {
    required this.legY,
    required this.mouth,
    required this.crown,
    required this.shadow,
  });

  factory PixelSprite.grid(
    List<String> rows, {
    required Map<String, int> inks,
    required List<PixelPoint> eyes,
    required int eyeArgb,
    required int legY,
    required PixelPoint mouth,
    required PixelPoint crown,
  }) {
    final parts = <PixelPart>[];
    var left = 32;
    var right = 0;
    var bottom = 0;
    for (var y = 0; y < rows.length; y++) {
      final row = rows[y];
      var x = 0;
      while (x < row.length) {
        final key = row[x];
        var end = x + 1;
        while (end < row.length && row[end] == key) {
          end++;
        }
        if (key != '.') {
          parts.add(_rectFor(key, x, y, end - x, inks));
          bottom = y + 1;
          if (y >= legY) {
            left = x < left ? x : left;
            right = end > right ? end : right;
          }
        }
        x = end;
      }
    }
    for (final eye in eyes) {
      parts.add(PixelEye(eye.x, eye.y, eyeArgb));
    }
    return PixelSprite(
      parts,
      legY: legY,
      mouth: mouth,
      crown: crown,
      shadow: (x: left - 1, y: bottom, w: right - left + 2),
    );
  }

  final List<PixelPart> parts;
  final int legY;
  final PixelPoint mouth;
  final PixelPoint crown;
  final PixelSpan shadow;
}

PixelRect _rectFor(String key, int x, int y, int w, Map<String, int> inks) {
  final tone = _toneKeys[key];
  if (tone != null) {
    return PixelRect.tone(x, y, w, 1, tone);
  }
  final argb = inks[key];
  if (argb == null) {
    throw ArgumentError.value(key, 'key', 'No ink for pixel');
  }
  return PixelRect.hex(x, y, w, 1, argb);
}

final class PetPalette {
  const PetPalette({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.dark,
    required this.light,
    required this.eye,
    required this.aura,
  });

  final Color primary;
  final Color secondary;
  final Color accent;
  final Color dark;
  final Color light;
  final Color eye;
  final Color aura;
}

const petFallbackSpeciesId = 'fox';

const petPalettes = <String, PetPalette>{
  'fox': PetPalette(
    primary: Color(0xFFf97316),
    secondary: Color(0xFFc2410c),
    accent: Color(0xFFfdba74),
    dark: Color(0xFF3b1306),
    light: Color(0xFFfff7ed),
    eye: Color(0xFF38bdf8),
    aura: Color(0xFF38bdf8),
  ),
  'kitty': PetPalette(
    primary: Color(0xFF8b5cf6),
    secondary: Color(0xFF6d28d9),
    accent: Color(0xFFc4b5fd),
    dark: Color(0xFF1e0b3d),
    light: Color(0xFFf5f3ff),
    eye: Color(0xFF22c55e),
    aura: Color(0xFFa855f7),
  ),
  'shiba': PetPalette(
    primary: Color(0xFFeab308),
    secondary: Color(0xFFca8a04),
    accent: Color(0xFFfef08a),
    dark: Color(0xFF3a2204),
    light: Color(0xFFffffff),
    eye: Color(0xFF713f12),
    aura: Color(0xFFfbbf24),
  ),
  'owl': PetPalette(
    primary: Color(0xFF0284c7),
    secondary: Color(0xFF0369a1),
    accent: Color(0xFF7dd3fc),
    dark: Color(0xFF0a1a33),
    light: Color(0xFFf0f9ff),
    eye: Color(0xFFfbbf24),
    aura: Color(0xFF67e8f9),
  ),
  'dragon': PetPalette(
    primary: Color(0xFFdc2626),
    secondary: Color(0xFF991b1b),
    accent: Color(0xFFfb923c),
    dark: Color(0xFF3b0a0a),
    light: Color(0xFFfde68a),
    eye: Color(0xFFfbbf24),
    aura: Color(0xFFf97316),
  ),
  'tabby': PetPalette(
    primary: Color(0xFFF2A65A),
    secondary: Color(0xFFC8652B),
    accent: Color(0xFFFBCB8E),
    dark: Color(0xFF3A1A0A),
    light: Color(0xFFFFF3DF),
    eye: Color(0xFF84CC16),
    aura: Color(0xFFFDE68A),
  ),
};

const _foxInks = {
  'n': 0xFF1C0A04,
  'k': 0xFF5B2A12,
  'm': 0xFFFED7AA,
  'w': 0xFFFFFFFF,
  'c': 0xFF7DD3FC,
  'y': 0xFFFBBF24,
  'g': 0xFF0EA5E9,
};

const _kittyInks = {
  'c': 0xFFA855F7,
  'n': 0xFFF472B6,
  'k': 0xFFF9A8D4,
  'm': 0xFFDDD6FE,
  'w': 0xFFFFFFFF,
  'g': 0xFF22C55E,
  'h': 0xFF86EFAC,
  'v': 0xFFA78BFA,
  'y': 0xFFFBBF24,
};

const _shibaInks = {
  'c': 0xFF38BDF8,
  'n': 0xFF1C1003,
  'k': 0xFFFEF3C7,
  'm': 0xFFE7E5E4,
  'w': 0xFFFFFFFF,
  'r': 0xFFEF4444,
  'R': 0xFFB91C1C,
  'y': 0xFFFBBF24,
  'Y': 0xFFFDE68A,
};

const _owlInks = {
  'b': 0xFFF59E0B,
  'B': 0xFFB45309,
  'm': 0xFFBAE6FD,
  'w': 0xFFFFFFFF,
  'r': 0xFFE11D48,
  'R': 0xFF9F1239,
  'g': 0xFFFBBF24,
  'c': 0xFF67E8F9,
  'k': 0xFFFEF3C7,
};

const _dragonInks = {
  'f': 0xFFFDE047,
  'F': 0xFFF97316,
  'h': 0xFFFEF3C7,
  'H': 0xFFD6D3D1,
  'n': 0xFF1C0505,
  'g': 0xFFFBBF24,
  'm': 0xFFF59E0B,
  'e': 0xFFFB923C,
  'E': 0xFFC2410C,
  'w': 0xFFFFFFFF,
};

final _foxBaby = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '.................o....o.........',
    '................oso..oso........',
    '................oslo.oslo.......',
    '...............oollpoollpo......',
    '...............oappppappppo.....',
    '....ooo.......oappppppppppo.....',
    '...oallo......oappppppppppoo....',
    '..oallllo.....oppppppppppppooo..',
    '..olllllo.....oppppppppppppppn..',
    '..ollllso.....osppllllllllllo...',
    '..oaappso.....ossplllllllloo....',
    '..oappppoooooossplllllo.........',
    '...oppppaaaaaapplllllo..........',
    '....opppppppppppllllo...........',
    '.....osspppppppppmmmo...........',
    '......oossssssssssso............',
    '.......oppooso.opposo...........',
    '.......okkooko.okkooko..........',
    '.......oooooooooooooooo.........',
  ],
  inks: _foxInks,
  eyes: [(x: 21, y: 15)],
  eyeArgb: 0xFF38BDF8,
  legY: 25,
  mouth: (x: 28, y: 18),
  crown: (x: 27, y: 10),
);

final _foxCompanion = PixelSprite.grid(
  [
    '................................',
    '................................',
    '.................o....o.........',
    '................oso..oso........',
    '................oslo.oslo.......',
    '................ollpoollpo......',
    '...............oappppappppo.....',
    '....oooo.......oappppppppppo....',
    '...oallao......opppppppppppo....',
    '..oallllo......oppppppppppppooo.',
    '..olllllo......oppppppppppppppn.',
    '..ollllso......ospppppllllllllo.',
    '..oaapppo......osppplllllllooo..',
    '..oappppo.......ossplllllloo....',
    '..oappppoooooooooosllllllo......',
    '..opppppaaaaaaaaaapplllllo......',
    '...opppppppppppppppplllllo......',
    '...osppppppppppppppplllllo......',
    '....osspppppppppppppmllllo......',
    '.....ossspppppppppppmmlllo......',
    '......oossssppppppssmmmmo.......',
    '........osssssssssssssmmo.......',
    '.........oppo.oso..oppooso......',
    '.........ospo.oso..ospooso......',
    '.........okko.oko..okkooko......',
    '.........okko.oko..okkooko......',
    '.........okkkooko..okkkookko....',
    '.........oooooooo..ooooooooo....',
  ],
  inks: _foxInks,
  eyes: [(x: 22, y: 8)],
  eyeArgb: 0xFF38BDF8,
  legY: 22,
  mouth: (x: 29, y: 11),
  crown: (x: 27, y: 5),
);

final _foxAwakened = PixelSprite.grid(
  [
    '................................',
    '..w.........c...................',
    '.................c....c.........',
    '.....u..........oco..oco.....w..',
    '...u.uu.........oslo.oslo.......',
    '...uucu.........ollpoollpo......',
    '..uccwcu.......oappyyappppo.....',
    '..ucwwcuo......oapppyppppppo....',
    '..ocwwwco......opppppppppppo....',
    '..occwcco......oppppppppppppooo.',
    '..oacccao......oppppppppppppppn.',
    '..oaappso......ospppppllllllllo.',
    '..oaapppo......osppplllllllooo..',
    'c.oappppo.......oyyyycyyyyo.....',
    '..oappppoooooooooosllgllllo...w.',
    '..opppppaaaaaaaaaapplllllo......',
    '...opppppppppppppppplllllo......',
    '...osppppppppppppppplllllo......',
    '....osspppppppppppppmllllo......',
    '.....ossspppppppppppmmlllo......',
    '......oossssppppppssmmmmo.......',
    '........osssssssssssssmmo.......',
    '.........oppo.oso..oppooso......',
    '.........ospo.oso..ospooso......',
    '.........okko.oko..okkooko......',
    '.........oyyo.oyo..oyyooyo......',
    '.........occcooco..occcoocco....',
    '.........oooooooo..ooooooooo....',
  ],
  inks: _foxInks,
  eyes: [(x: 22, y: 8)],
  eyeArgb: 0xFF38BDF8,
  legY: 22,
  mouth: (x: 29, y: 11),
  crown: (x: 27, y: 5),
);

final _kittyBaby = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '.............o.......o..........',
    '............oao.....oao.........',
    '............okao...oako.........',
    '...........oakkoooooookko.......',
    '...........oapppppppppppo.......',
    '..........oappsppsppppppo.......',
    '..........oapppppppppppppo......',
    '..........opppppppppppppppo.....',
    '..........oppppppppppplllkoo....',
    '..........ospppppppplllllov.....',
    '...........osspppppplllllovv....',
    '............oosspppllllloo......',
    '...........oapppsllllllo........',
    '..........oappsssslllllo........',
    '.........oappsaaaaspllllo.......',
    '..ooo....oapsapppsosopppo.......',
    '.oaapo..oapsappppsosopppo.......',
    '.opppo..oasspppppsolollllo......',
    '.ossppoooossssssssoooooooo......',
    '..ossspppppsssssoooooooo........',
    '...ooooooooooooo................',
  ],
  inks: _kittyInks,
  eyes: [(x: 19, y: 13)],
  eyeArgb: 0xFF22C55E,
  legY: 23,
  mouth: (x: 26, y: 16),
  crown: (x: 25, y: 9),
);

final _kittyCompanion = PixelSprite.grid(
  [
    '................................',
    '...............o.......o........',
    '..............oao.....oao.......',
    '..............okao...oako.......',
    '.............oakkooooookko......',
    '.............oapppppppppppo.....',
    '............oappsppsppppppo.....',
    '............oapppppppppppppo....',
    '............oppppppppppppppo....',
    '............opppppppppplllkoo...',
    '............ospppppppplllllov...',
    '.............ossppppplllllo.vv..',
    '.............oosspllllllo.......',
    '............oappspllllllo.......',
    '...........oapppppllllllo.......',
    '...........oappppppllllllo......',
    '..........oappppppplllllo.......',
    '..........oappssssplllllo.......',
    '.........oappsaaaaspllllo.......',
    '.........oapsaappppslllllo......',
    '.........oapsappppossoappo......',
    '........oapsappppsossoappo......',
    '........oapsappppsossoappo......',
    '........oapsappppsossoappo......',
    '..ooo...oapssppppsossoappo......',
    '.oaapo..oassppppso.ssoappo......',
    '.opppo..osssssssso.llollllo.....',
    '.ossppoooossssssssoooooooo......',
    '..ossspppppssssssoooooooo.......',
    '...ooooooooooooo................',
  ],
  inks: _kittyInks,
  eyes: [(x: 21, y: 7)],
  eyeArgb: 0xFF22C55E,
  legY: 21,
  mouth: (x: 27, y: 10),
  crown: (x: 27, y: 6),
);

final _kittyAwakened = PixelSprite.grid(
  [
    '...y...........h.......h.......w',
    '..yhy.........ogo.....ogo.......',
    '...y..........okgo...ogko.......',
    '.............oakkooooookko...h..',
    '.............oapppgpppppppo.....',
    '............oappgppgppppppo.....',
    '............oapppppppppppppo....',
    '..w.........oppppppppppppppo....',
    '............opppppppppplllkoo...',
    '............ospppppppplllllov...',
    '.............ossppppplllllo.vv..',
    '.............oyyyyycyyyyo.......',
    '............oappsplllylo........',
    '...........oapppppllllyo.....h..',
    '...........oappppppllllllo......',
    '..........oappgpppplllllo.......',
    '..........oappggggplllllo.......',
    '...w.....oappghhhhgpllllo.......',
    '.........oapghhpppg.lllllo......',
    '.........oapghppppossoappo......',
    '........oapghppppgossoappo......',
    '........oapghppppgossoappo......',
    '........oapsgppppgossoappo......',
    '..ooo...oapssggggsossoappo......',
    '.ohhgo..oassppppso.ssoappo......',
    '.ogggo..osssssssso.ggogggo......',
    '.ossppoooossssssssoooooooo......',
    '..ossspppppssssssoooooooo.......',
    '...ooooooooooooo................',
  ],
  inks: _kittyInks,
  eyes: [(x: 21, y: 7)],
  eyeArgb: 0xFF22C55E,
  legY: 21,
  mouth: (x: 27, y: 10),
  crown: (x: 27, y: 6),
);

final _shibaBaby = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................o.....o.........',
    '...............oao...oao........',
    '...............okao.oako........',
    '..............oakkooooookko.....',
    '..............oappppppppppo.....',
    '.............oappppppppppppo....',
    '.............oppppppppppppppo...',
    '.............oppppppppppplloo...',
    '.............ospppppplllllln....',
    '...oooo......osspplllllllo......',
    '..oaaaao......ossllllloo........',
    '..oallllooooooossllllo..........',
    '..oplsslpoaaaaaapllllo..........',
    '..oppllpppppppppplllo...........',
    '...oopppppppppppmllo............',
    '....osssssssssssmmo.............',
    '.....oppooso.oppooso............',
    '.....olloolo.olloolo............',
    '.....olllooloollloolo...........',
    '.....oooooooooooooooo...........',
  ],
  inks: _shibaInks,
  eyes: [(x: 20, y: 14)],
  eyeArgb: 0xFF713F12,
  legY: 24,
  mouth: (x: 26, y: 17),
  crown: (x: 25, y: 9),
);

final _shibaCompanion = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '.................o.....o........',
    '................oao...oao.......',
    '................okao.oako.......',
    '...............oakkooooookko....',
    '...............oappppppppppo....',
    '..............oappppppppppppo...',
    '..............oppppppppppppppo..',
    '..............opppppppppplllloo.',
    '.......oooo...osppppplllllllln..',
    '......oaaaao..osspplllllllllo...',
    '.....oallllao..ossllllllloo.....',
    '.....oplsslpo...orrrrrrrro......',
    '.....oppllppoaaaaaaaarrwrrrro...',
    '......opppppppppppppppprrrrro...',
    '......ospppppppppppppplrRro.....',
    '......osspppppppppppppllRo......',
    '.......osssppppppppppmllo.......',
    '.......osssssppppppssmmmo.......',
    '........oosssssssssssmmo........',
    '.........oppooso..oppooso.......',
    '.........oppooso..oppooso.......',
    '.........oppooso..oppooso.......',
    '.........olloolo..olloolo.......',
    '.........ollloolo.ollloolo......',
    '.........oooooooo.oooooooo......',
  ],
  inks: _shibaInks,
  eyes: [(x: 22, y: 9)],
  eyeArgb: 0xFF713F12,
  legY: 21,
  mouth: (x: 29, y: 11),
  crown: (x: 27, y: 6),
);

final _shibaAwakened = PixelSprite.grid(
  [
    '....Y......................w....',
    '...YyY...........y.....y........',
    '....Y...........................',
    '..w..............o.....o........',
    '................oyo...oyo.......',
    '................okao.oako....Y..',
    '...............oakkooooookkoYyY.',
    '...........RRorrrrrrrrrrrro..Y..',
    '..........RrrRorwrrrrrwrro......',
    '...........RR.oppppppppppppppo..',
    '..............opppppppppplllloo.',
    '.......oooo...osppppplllllllln..',
    '......oyyyyo..osspplllllllllo...',
    '.....oyYYYYyo..ossllllllloo.....',
    '.....oyYwwYyo...oyyyyyyyyo......',
    '.....oyyYYyyoaaaaaaaayyyycyyyo..',
    '......oppyypppppppppppyyyyyo....',
    '......ospppppppppppppplllo......',
    '......osspppppppppppppllo.......',
    '.......osssppppppppppmllo.......',
    '.......osssssppppppssmmmo.......',
    '........oosssssssssssmmo........',
    '.........oppooso..oppooso.......',
    '.........oppooso..oppooso.......',
    '.........oppooso..oppooso.......',
    '.........oyyooyo..oyyooyo.......',
    '.........oyyyooyo.oyyyooyo......',
    '.........oooooooo.oooooooo......',
  ],
  inks: _shibaInks,
  eyes: [(x: 22, y: 9)],
  eyeArgb: 0xFF713F12,
  legY: 21,
  mouth: (x: 29, y: 11),
  crown: (x: 27, y: 6),
);

final _owlBaby = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '..........o.........o...........',
    '..........oao......oao..........',
    '..........oappooooppao..........',
    '.........oappppppppppao.........',
    '........oalllllplllllpo.........',
    '........oplllllplllllpo.........',
    '........oplllllblllllpo.........',
    '........oplllllblllllso.........',
    '........oaplllpbplllsso.........',
    '........oapppppBppppsso.........',
    '........opmlmlmlmlmpsso.........',
    '........oplmlmlmlmlpsso.........',
    '........oplllllllllpsso.........',
    '.........ospllllllpsso..........',
    '..........oossssssssoo..........',
    '..........obbo..obbo............',
    '..........oooo..oooo............',
  ],
  inks: _owlInks,
  eyes: [(x: 11, y: 15), (x: 17, y: 15)],
  eyeArgb: 0xFFFBBF24,
  legY: 25,
  mouth: (x: 17, y: 18),
  crown: (x: 23, y: 11),
);

final _owlCompanion = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '.........o............o.........',
    '.........oao.........oao........',
    '.........oapo.......opao........',
    '........oappoooooooooppo........',
    '........oappppppppppppppo.......',
    '.......oaplllllplllllpppo.......',
    '.......opplllllplllllpppo.......',
    '.......opplllllblllllpppo.......',
    '.......opplllllblllllppso.......',
    '.......oapplllpbplllppsso.......',
    '.......oappppppBpppppsso........',
    '.......oapppppppppppppsso.......',
    '.......opplmlllmlllmlpsaso......',
    '.......oplmlmlmlmlmlmpsaso......',
    '.......oplllllllllllllsaso......',
    '.......opplmlllmlllmlpsaso......',
    '.......oplmlmlmlmlmlmpssso......',
    '........opllllllllllllsso.......',
    '........osplllllllllpsso........',
    '.........ossppppppppssso........',
    '..........oossssssssooo.........',
    '..........obbbo..obbbo..........',
    '.........oboboboobobobo.........',
    '.....oooooooooooooooooooooo.....',
    '.....orrrrrrrrrrrrrrrrrrrro.....',
    '.....oRwwwwwwwwwwwwwwwwwwwo.....',
    '.....oooooooooooooooooooooo.....',
  ],
  inks: _owlInks,
  eyes: [(x: 11, y: 8), (x: 17, y: 8)],
  eyeArgb: 0xFFFBBF24,
  legY: 24,
  mouth: (x: 17, y: 11),
  crown: (x: 25, y: 6),
);

final _owlAwakened = PixelSprite.grid(
  [
    '..c.........................w...',
    '.....w..........g...............',
    '.........c............c....c....',
    '.........oco.........oco........',
    '.........ocgo.......ogco........',
    '........oappoooggooooppo........',
    '........oappppgccgppppppo.......',
    '.......oaplllllplllllpppo.......',
    '.......opplllllplllllpppo.......',
    '.......opplllllblllllpppo.......',
    '.......opplllllblllllppso.......',
    '...o...oapplllpbplllppsso..o....',
    '..oco..oappppppBpppppsso..oco...',
    '..ocao.oapppppppppppppssooaco...',
    '.occao.opplmlllmlllmlpssoacco...',
    '.ocaaaooplmlmlmlmlmlmpsoaaaco...',
    'occaaasopllllllllllllsoaaacco...',
    'ocaaaasoopllmlllmlllpsoaaaaco...',
    '.ocaassooplmlmlmlmlpsossaco.....',
    '..oosso.osplllllllllpsoosso.....',
    '....oo...ossppppppppsssooo......',
    '..........oossssssssooo.........',
    '..........obbbo..obbbo..........',
    '.........oboboboobobobo.........',
    '.....oooooooooooooooooooooo.....',
    '.....occcgccccccccccgccccco.....',
    '.....oRwwwwwwwwwwwwwwwwwwwo.....',
    '.....oooooooooooooooooooooo.....',
  ],
  inks: _owlInks,
  eyes: [(x: 11, y: 8), (x: 17, y: 8)],
  eyeArgb: 0xFFFBBF24,
  legY: 24,
  mouth: (x: 17, y: 11),
  crown: (x: 25, y: 6),
);

final _dragonBaby = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '.................of..of.........',
    '.................oFo.oFo........',
    '................oappppppo.......',
    '...............oappppppppoo.....',
    '..............oappppppppppoo....',
    '..............opppppppppppppno..',
    '.........oo...ospppppppppppo....',
    '........oeso..osspplllllllo.....',
    '.f......oeEso..osslllllloo......',
    'fFf...oooeeooooossllllloo.......',
    'oFFo.oapppppppppllllllo.........',
    '.opppppppppppppplllllo..........',
    '..osssppppppppppmllllo..........',
    '.....osllmllmllmllmllo..........',
    '......oooooooooooooooo..........',
    '......oppo.oso.oppooso..........',
    '......ohhhooho.ohhhoho..........',
    '......oooooooo.ooooooo..........',
  ],
  inks: _dragonInks,
  eyes: [(x: 19, y: 14)],
  eyeArgb: 0xFFFBBF24,
  legY: 25,
  mouth: (x: 28, y: 16),
  crown: (x: 26, y: 9),
);

final _dragonCompanion = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................oo..oo..........',
    '................oho.oho.........',
    '.......oo........oho.oho........',
    '.......oso......oappppppo.......',
    '......oeeso....oappppppppppo....',
    '......oeeeso...opppppppppppooo..',
    '......oeEeeso..oppppppppppppppno',
    '.......oeEeeso.ospppppppppppppo.',
    '.f.....oeoEeesoossppplllllllloo.',
    'fFf.....oEeeeso.ossllllllloo....',
    'FfFf....ooeEeso..ospllllo.......',
    'oFFo..oFoFoooooo.opplllllo......',
    '.opo.oappppppppppppppllllo......',
    '.oppoppppppppppppppllllo........',
    '..ossppppppppppppppllllo........',
    '...ooossppppppppppppplllo.......',
    '......ossllmllmllmllmllo........',
    '.......oollmllmllmllmlo.........',
    '........oooooooooooooo..........',
    '........oppo.oso.oppo.oso.......',
    '........ospo.oso.ospo.oso.......',
    '........ohhhooho.ohhhooho.......',
    '........oooooooo.oooooooo.......',
  ],
  inks: _dragonInks,
  eyes: [(x: 21, y: 9)],
  eyeArgb: 0xFFFBBF24,
  legY: 23,
  mouth: (x: 29, y: 12),
  crown: (x: 27, y: 5),
);

final _dragonAwakened = PixelSprite.grid(
  [
    '...F.........f.............f....',
    '..fFf...........................',
    '...o.....F.....go...go..........',
    '...oso.........ogo.ogo.......F..',
    '...oeso.........ogo.ogo.....fFf.',
    '...oeesoo.......ogo.ogo.........',
    '...oeEeoso.....Ffpppppfo........',
    '....oeoeeso....oappppppppppo....',
    '....oeeEeeeEeesopppppppppppooo..',
    '.....oeeEeeEeeeoppppppppppppppno',
    '.f....oeeEeeEeeospppppppppppppo.',
    'fFf....oeeEeeEeossppplllllllloo.',
    'fFfFf...oeeoeeosossllllllloo....',
    'FfFfF....ooEeEesoospllllo..f....',
    'oFfFo.FfFfFfFfFfFopplllllo......',
    '.oFFooappppppppppppppllllo......',
    '.oppoppppppppppppppllllo........',
    '..ossppppppppppppppllllo....F...',
    '...ooossppppppppppppplllo.......',
    '......ossggmggmggmggmglo........',
    '.......ooggmggmggmggmgo.........',
    '........oooooooooooooo..........',
    '........oppo.oso.oppo.oso.......',
    '........ospo.oso.ospo.oso.......',
    '........ogggoogo.ogggoogo.......',
    '........oooooooo.oooooooo.......',
  ],
  inks: _dragonInks,
  eyes: [(x: 21, y: 9)],
  eyeArgb: 0xFFFBBF24,
  legY: 23,
  mouth: (x: 29, y: 12),
  crown: (x: 27, y: 5),
);

const _tabbyInks = {
  'n': 0xFFE8737A,
  'k': 0xFFF9B4A8,
  'm': 0xFFF3D9B5,
  'w': 0xFFFFFFFF,
  'r': 0xFF14B8A6,
  'R': 0xFF0F766E,
  'g': 0xFFFBBF24,
  'G': 0xFFB45309,
  'y': 0xFFFDE68A,
};

final _tabbyBaby = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '................................',
    '...............o......o.........',
    '..............oko....oko........',
    '..............okpoooopkpo.......',
    '.............opsppsppspppo......',
    '.............oppppspppppppo.....',
    '.......ooooooopppppppppppppo....',
    '.....oopsppspopppppppppplllo....',
    '....opppsppspopsppppppplllln....',
    '...ospppppppppopppsppllllllo....',
    '...ospspppsppppppspplllllo......',
    '..ossspppsppppppppsmmllllo......',
    '..osspppooooooooooommllo........',
    '..ossoppssppssppssolllllo.......',
    '..ooosppssppssppssollollo.......',
    '....ooooooooooooooooooooo.......',
  ],
  inks: _tabbyInks,
  eyes: [(x: 19, y: 18)],
  eyeArgb: 0xFF84CC16,
  legY: 24,
  mouth: (x: 27, y: 21),
  crown: (x: 24, y: 13),
);

final _tabbyCompanion = PixelSprite.grid(
  [
    '................................',
    '................................',
    '................................',
    '................................',
    '..oooo..........................',
    '.opppso.........o.....o.........',
    '.ossoso........oko...oko........',
    '.oppooo........okpo.opkpo.......',
    '.osso.........opsppsppsppo......',
    '.oppo........oppppspppppppo.....',
    '.osso........opppppppppppppo....',
    '..oppo.......ospspppppplllllo...',
    '..osso.......osppppppplllllno...',
    '..oppo.......ospsppppllllllo....',
    '...osso......oosspppllllllo.....',
    '...oppoooooooooorrrrrrrro.......',
    '...osspsppsppspppprRgRro........',
    '...ospppsppsppspppplgGglo.......',
    '...ossppsppsppsppppllglllo......',
    '...ospppppppppppppplmllllo......',
    '....osppppppppppppplmmlllo......',
    '....ossspppppppppppsmmmmo.......',
    '.....oossssssssssssmmmmo........',
    '......opposso....opposso........',
    '......opposso....opposso........',
    '......opposso....opposso........',
    '......ollollo....ollollo........',
    '......ooooooo....ooooooo........',
  ],
  inks: _tabbyInks,
  eyes: [(x: 18, y: 10)],
  eyeArgb: 0xFF84CC16,
  legY: 23,
  mouth: (x: 28, y: 13),
  crown: (x: 25, y: 6),
);

final _tabbyAwakened = PixelSprite.grid(
  [
    '.....w.....................g....',
    '..........................gyg...',
    '..g.........y..............g....',
    '.gyg............................',
    '..oooo..........................',
    '.ogwygo.........o.....o.........',
    '.ogyogo........oyo...oyo.....w..',
    '.oggooo........okpo.opkpo.......',
    '.oggo.........opgppgppgppo......',
    '.oppo........oppppgppppppo......',
    '.oggo........opppppppppppppo....',
    '..oppo.......ospspppppplllllo...',
    '..oggo.......osppppppplllllno...',
    '..oppo.......ospsppppllllllo....',
    '...oggo......oosspppllllllo.....',
    '...oppoooooooooorrrrrrrro.......',
    '...osspsppsppspppprgggRro.......',
    '...ospppsppsppsppppgywglo.......',
    '...ossppsppsppspppplgglllo......',
    '...ospppppppppppppplmllllo......',
    '....osppppppppppppplmmlllo......',
    '....ossspppppppppppsmmmmo.......',
    '.....oossssssssssssmmmmo........',
    '......opposso....opposso........',
    '......opposso....opposso........',
    '......oyyoyyo....oyyoyyo........',
    '......ogyogyo....ogyogyo........',
    '......ooooooo....ooooooo........',
  ],
  inks: _tabbyInks,
  eyes: [(x: 18, y: 10)],
  eyeArgb: 0xFF84CC16,
  legY: 23,
  mouth: (x: 28, y: 13),
  crown: (x: 25, y: 6),
);

final petSprites = <String, Map<PetStage, PixelSprite>>{
  'fox': {
    PetStage.baby: _foxBaby,
    PetStage.companion: _foxCompanion,
    PetStage.awakened: _foxAwakened,
  },
  'kitty': {
    PetStage.baby: _kittyBaby,
    PetStage.companion: _kittyCompanion,
    PetStage.awakened: _kittyAwakened,
  },
  'shiba': {
    PetStage.baby: _shibaBaby,
    PetStage.companion: _shibaCompanion,
    PetStage.awakened: _shibaAwakened,
  },
  'owl': {
    PetStage.baby: _owlBaby,
    PetStage.companion: _owlCompanion,
    PetStage.awakened: _owlAwakened,
  },
  'dragon': {
    PetStage.baby: _dragonBaby,
    PetStage.companion: _dragonCompanion,
    PetStage.awakened: _dragonAwakened,
  },
  'tabby': {
    PetStage.baby: _tabbyBaby,
    PetStage.companion: _tabbyCompanion,
    PetStage.awakened: _tabbyAwakened,
  },
};

Color petPrimaryColor(String speciesId) =>
    (petPalettes[speciesId] ?? petPalettes[petFallbackSpeciesId]!).primary;
