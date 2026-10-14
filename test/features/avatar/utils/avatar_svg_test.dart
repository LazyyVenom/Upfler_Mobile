import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';

void main() {
  group('avatarDataUri', () {
    test('wraps an encoded plain svg in the data uri the backend accepts', () {
      const config = PixelAvatarConfig(
        skinTone: SkinTone.tan,
        hairStyle: HairStyle.spiky,
        headwear: Headwear.beanie,
        glasses: Glasses.vrVisor,
        aura: AuraEffect.sparkles,
        background: BackgroundPattern.ocean,
      );

      final uri = avatarDataUri(config);

      const prefix = 'data:image/svg+xml;utf8,';
      expect(uri.startsWith(prefix), isTrue);
      expect(uri.contains('<'), isFalse);
      final markup = Uri.decodeComponent(uri.substring(prefix.length));
      expect(
        markup.startsWith('<svg xmlns="http://www.w3.org/2000/svg"'),
        isTrue,
      );
      expect(markup.endsWith('</svg>'), isTrue);
      expect(markup.contains('fill="#075985"'), isTrue);
    });

    test('uses the stored background color when one is set', () {
      const config = PixelAvatarConfig(bgColor: '#abcdef');

      final markup = Uri.decodeComponent(
        avatarDataUri(config).substring('data:image/svg+xml;utf8,'.length),
      );

      expect(
        markup.contains('<rect width="32" height="32" fill="#abcdef"/>'),
        isTrue,
      );
    });
  });
}
