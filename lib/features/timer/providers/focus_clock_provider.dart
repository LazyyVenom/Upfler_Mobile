import 'package:flutter_riverpod/flutter_riverpod.dart';

final focusNowMsProvider = Provider<int Function()>(
  (ref) =>
      () => DateTime.now().millisecondsSinceEpoch,
);
