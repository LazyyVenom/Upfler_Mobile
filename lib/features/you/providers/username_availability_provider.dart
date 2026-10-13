import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';

const usernameCheckDebounce = Duration(milliseconds: 400);

final usernameAvailabilityProvider = FutureProvider.autoDispose
    .family<bool, String>((ref, username) async {
      await Future<void>.delayed(usernameCheckDebounce);
      return ref.read(profileRepositoryProvider).isUsernameAvailable(username);
    });
