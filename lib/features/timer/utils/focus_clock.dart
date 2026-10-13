int remainingSeconds({required int targetEndMs, required int nowMs}) {
  final remainingMs = targetEndMs - nowMs;
  if (remainingMs <= 0) {
    return 0;
  }
  return (remainingMs + 999) ~/ 1000;
}

int stopwatchElapsedMs({
  required bool isRunning,
  required int? startTimeMs,
  required int elapsedMs,
  required int nowMs,
}) {
  if (isRunning && startTimeMs != null) {
    return nowMs - startTimeMs < 0 ? 0 : nowMs - startTimeMs;
  }
  return elapsedMs;
}

DateTime utcFromMs(int ms) =>
    DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
