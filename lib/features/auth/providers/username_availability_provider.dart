import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';

const usernameAvailabilityDebounce = Duration(milliseconds: 400);

final usernameAvailabilityProvider = FutureProvider.autoDispose
    .family<bool, String>((ref, username) async {
      await Future<void>.delayed(usernameAvailabilityDebounce);
      if (!ref.mounted) {
        return false;
      }
      return ref.read(profileRepositoryProvider).isUsernameAvailable(username);
    }, retry: (_, _) => null);
