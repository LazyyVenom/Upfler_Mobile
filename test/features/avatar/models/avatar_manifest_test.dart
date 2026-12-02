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
            'color_channel': 'gold',
          },
        ],
        'headShape': [
          {
            'slug': 'classic',
            'slot': 'headShape',
            'name': 'Classic',
            'color_channel': null,
          },
        ],
      },
    });

    final gold = manifest.itemsBySlot['hairColor']!.single;
    expect(gold.slug, 'golden');
    expect(gold.slot, 'hairColor');
    expect(gold.name, 'Golden');
    expect(gold.colorChannel, 'gold');

    final classic = manifest.itemsBySlot['headShape']!.single;
    expect(classic.colorChannel, isNull);
  });

  test('treats color_channel as optional', () {
    final asset = AvatarAsset.fromJson({
      'slug': 'brown',
      'slot': 'hairColor',
      'name': 'Brown',
    });
    expect(asset.colorChannel, isNull);
  });
}
