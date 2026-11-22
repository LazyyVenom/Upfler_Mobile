import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/data/pets_repository.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

String petQuoteDayKey(Ref ref) {
  final now = ref.read(clockProvider)();
  return todayKey(ref.read(profileTimeZoneProvider), now: now);
}

class PetQuoteController extends AsyncNotifier<PetQuote?> {
  String? _fetchedFor;

  @override
  Future<PetQuote?> build() async {
    ref.watch(currentUsernameProvider);
    _fetchedFor = petQuoteDayKey(ref);
    try {
      return await ref.read(petsRepositoryProvider).fetchQuote();
    } on Object {
      return null;
    }
  }

  void refreshIfStale() {
    if (_fetchedFor != petQuoteDayKey(ref)) {
      ref.invalidateSelf();
    }
  }
}

final petQuoteProvider = AsyncNotifierProvider<PetQuoteController, PetQuote?>(
  PetQuoteController.new,
);
