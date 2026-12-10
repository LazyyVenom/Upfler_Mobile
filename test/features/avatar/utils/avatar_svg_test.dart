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
      const config = PixelAvatarConfig(
        background: BackgroundPattern.dark,
        bgColor: '#abcdef',
      );

      final markup = Uri.decodeComponent(
        avatarDataUri(config).substring('data:image/svg+xml;utf8,'.length),
      );

      expect(
        markup.contains(
          '<rect x="0" y="0" width="32" height="32" fill="#abcdef"/>',
        ),
        isTrue,
      );
    });

    test('omits the backdrop when the background is none', () {
      const config = PixelAvatarConfig(bgColor: '#abcdef');

      expect(avatarSvgMarkup(config).contains('height="32"'), isFalse);
    });

    test('exports the feminine layers', () {
      const config = PixelAvatarConfig(
        hairStyle: HairStyle.ponytail,
        eyes: EyeExpression.lashes,
        mouth: MouthExpression.lipstick,
        headwear: Headwear.bow,
      );

      final markup = avatarSvgMarkup(config);

      expect(
        markup.contains(
          '<rect x="28" y="8" width="2" height="1" fill="#c25b6e"/>',
        ),
        isTrue,
      );
      expect(
        markup.contains(
          '<rect x="14" y="22" width="4" height="1" fill="#8e3446"/>',
        ),
        isTrue,
      );
      expect(
        markup.contains(
          '<rect x="23" y="13" width="1" height="1" fill="#0c0805"/>',
        ),
        isTrue,
      );
      expect(
        markup.indexOf('<rect x="27" y="9" width="5" height="12"'),
        lessThan(markup.indexOf('<polygon')),
      );
    });
  });
}
