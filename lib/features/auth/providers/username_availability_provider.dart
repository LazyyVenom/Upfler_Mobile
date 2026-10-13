import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';

const usernameAvailabilityDebounce = Duration(milliseconds: 400);

enum UsernameAvailability { idle, checking, available, taken, error }

final usernameAvailabilityProvider = FutureProvider.autoDispose
    .family<bool, String>((ref, username) async {
      await Future<void>.delayed(usernameAvailabilityDebounce);
      if (!ref.mounted) {
        return false;
      }
      return ref.read(profileRepositoryProvider).isUsernameAvailable(username);
    }, retry: (_, _) => null);

UsernameAvailability usernameAvailabilityFrom(AsyncValue<bool>? value) {
  if (value == null) {
    return UsernameAvailability.idle;
  }
  if (value.hasError) {
    return UsernameAvailability.error;
  }
  if (!value.hasValue) {
    return UsernameAvailability.checking;
  }
  return value.requireValue
      ? UsernameAvailability.available
      : UsernameAvailability.taken;
}
