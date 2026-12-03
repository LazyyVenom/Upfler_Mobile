import 'package:upfler_mobile/core/watch/watch_link.dart';

class InMemoryWatchTokenStore implements WatchTokenStore {
  InMemoryWatchTokenStore([this.value]);

  String? value;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> write(String refresh) async => value = refresh;

  @override
  Future<void> delete() async => value = null;
}
