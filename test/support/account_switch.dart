import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';

class _ActiveUsername extends Notifier<String?> {
  @override
  String? build() => 'me';
}

final activeUsernameProvider = NotifierProvider<_ActiveUsername, String?>(
  _ActiveUsername.new,
);

final switchableUsername = currentUsernameProvider.overrideWith(
  (ref) => ref.watch(activeUsernameProvider),
);

void switchAccount(ProviderContainer container, String username) {
  container.read(activeUsernameProvider.notifier).state = username;
}
