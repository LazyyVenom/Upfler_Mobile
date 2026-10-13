import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/page.dart';

void main() {
  test('parses a backend page', () {
    final page = Page.fromJson({
      'items': [
        {'id': 'a'},
        {'id': 'b'},
      ],
      'total': 2,
      'page': 1,
      'size': 100,
      'pages': 1,
    }, (json) => json['id'] as String);
    expect(page.items, ['a', 'b']);
    expect(page.pages, 1);
  });
}
