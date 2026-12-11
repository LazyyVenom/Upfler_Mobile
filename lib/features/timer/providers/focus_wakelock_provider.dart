import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class FocusWakelock {
  const FocusWakelock();

  Future<void> keepAwake(bool enabled) async {
    try {
      await WakelockPlus.toggle(enable: enabled);
    } on Object {
      return;
    }
  }
}

final focusWakelockProvider = Provider<FocusWakelock>(
  (ref) => const FocusWakelock(),
);
