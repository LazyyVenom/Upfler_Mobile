import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

void main() {
  test('in-memory storage saves and clears both tokens', () async {
    final storage = InMemoryTokenStorage();
    expect(await storage.readAccess(), isNull);

    await storage.save('a', 'r');
    expect(await storage.readAccess(), 'a');
    expect(await storage.readRefresh(), 'r');

    await storage.clear();
    expect(await storage.readAccess(), isNull);
    expect(await storage.readRefresh(), isNull);
  });
}
