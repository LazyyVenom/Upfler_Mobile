import 'package:upfler_mobile/core/watch/watch_bridge.dart';

typedef WatchSession = ({String access, String refresh, String baseUrl});

class RecordingWatchBridge implements WatchBridge {
  final sessions = <WatchSession>[];
  int clears = 0;
  bool available = false;
  Object? error;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<void> setSession({
    required String access,
    required String refresh,
    required String baseUrl,
  }) async {
    if (error case final failure?) throw failure;
    sessions.add((access: access, refresh: refresh, baseUrl: baseUrl));
  }

  @override
  Future<void> clearSession() async {
    if (error case final failure?) throw failure;
    clears++;
  }
}
