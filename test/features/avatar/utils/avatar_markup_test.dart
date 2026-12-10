import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_markup.dart';

const _markup =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" width="200" height="200">'
    '<rect width="32" height="32" fill="#064e3b"/>'
    '<g fill="#ffffff" opacity="0.5"><rect x="1" y="1" width="2" height="2"/></g>'
    '<polygon points="0,0 4,0 0,4" fill="#ff0000"/>'
    '<rect x="5" y="5" width="0" height="2"/>'
    '</svg>';

void main() {
  test('decodes an svg data uri and passes raw markup through', () {
    final encoded = 'data:image/svg+xml;utf8,${Uri.encodeComponent(_markup)}';
    expect(svgMarkupFromSrc(encoded), _markup);
    expect(svgMarkupFromSrc('  $_markup  '), _markup);
  });

  test('rejects sources that are not svg', () {
    expect(svgMarkupFromSrc('https://example.com/a.png'), isNull);
    expect(svgMarkupFromSrc('data:image/svg+xml;utf8'), isNull);
    expect(svgMarkupFromSrc('data:image/svg+xml;utf8,%E0%A4%A'), isNull);
  });

  test('parses rects and polygons with inherited fill and opacity', () {
    final parsed = parseAvatarMarkup(_markup)!;
    expect(parsed.viewBoxSize, 32);
    expect(parsed.fills.length, 3);

    final background = parsed.fills[0];
    expect(background.color.toARGB32(), 0xFF064E3B);

    final grouped = parsed.fills[1];
    expect(grouped.color.toARGB32() >> 24, 0x80);
    expect(grouped.color.toARGB32() & 0xFFFFFF, 0xFFFFFF);
    expect(grouped.path.getBounds().left, 1);

    final polygon = parsed.fills[2];
    expect(polygon.color.toARGB32(), 0xFFFF0000);
    expect(polygon.path.getBounds().right, 4);
  });

  test('returns null when there is no svg root', () {
    expect(parseAvatarMarkup('<div></div>'), isNull);
  });

  test('parsed avatars are reused across builds', () {
    final encoded = 'data:image/svg+xml;utf8,${Uri.encodeComponent(_markup)}';
    final first = avatarMarkupFromSrc(encoded);
    expect(first, isNotNull);
    expect(identical(avatarMarkupFromSrc(encoded), first), isTrue);
    expect(avatarMarkupFromSrc('https://example.com/a.png'), isNull);
  });
}
