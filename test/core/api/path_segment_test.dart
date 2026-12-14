import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/path_segment.dart';

void main() {
  test('leaves plain ids untouched', () {
    expect(pathSegment('8f14e45f-ceea-4672'), '8f14e45f-ceea-4672');
    expect(pathSegment(42), '42');
  });

  test('encodes separators so a value stays one segment', () {
    expect(pathSegment('../admin'), '..%2Fadmin');
    expect(pathSegment('a/b'), 'a%2Fb');
  });

  test('encodes query and fragment markers', () {
    expect(pathSegment('x?role=admin'), 'x%3Frole%3Dadmin');
    expect(pathSegment('x#frag'), 'x%23frag');
  });

  test('encodes spaces, percent signs and unicode', () {
    expect(pathSegment('a b'), 'a%20b');
    expect(pathSegment('100%'), '100%25');
    expect(pathSegment('ñ'), '%C3%B1');
  });
}
