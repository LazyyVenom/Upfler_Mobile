import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';

void main() {
  test('parses items_by_slot with the backend field names', () {
    final manifest = AvatarManifest.fromJson({
      'items_by_slot': {
        'hairColor': [
          {
            'slug': 'golden',
            'slot': 'hairColor',
            'name': 'Golden',
            'tier': 'LEVEL',
            'required_value': 5,
            'color_channel': 'gold',
            'is_unlocked': false,
          },
        ],
        'headShape': [
          {
            'slug': 'classic',
            'slot': 'headShape',
            'name': 'Classic',
            'tier': 'FREE',
            'required_value': 0,
            'color_channel': null,
            'is_unlocked': true,
          },
        ],
      },
    });

    final gold = manifest.itemsBySlot['hairColor']!.single;
    expect(gold.slug, 'golden');
    expect(gold.tier, 'LEVEL');
    expect(gold.requiredValue, 5);
    expect(gold.colorChannel, 'gold');
    expect(gold.isUnlocked, isFalse);

    final classic = manifest.itemsBySlot['headShape']!.single;
    expect(classic.colorChannel, isNull);
    expect(classic.isUnlocked, isTrue);
  });

  test('applies defaults when optional fields are absent', () {
    final asset = AvatarAsset.fromJson({
      'slug': 'brown',
      'slot': 'hairColor',
      'name': 'Brown',
      'tier': 'FREE',
    });
    expect(asset.requiredValue, 0);
    expect(asset.colorChannel, isNull);
    expect(asset.isUnlocked, isTrue);
  });
}
