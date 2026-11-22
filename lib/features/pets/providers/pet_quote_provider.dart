import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/data/pets_repository.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';

class PetQuoteController extends AsyncNotifier<PetQuote?> {
  @override
  Future<PetQuote?> build() async {
    ref.watch(currentUsernameProvider);
    try {
      return await ref.read(petsRepositoryProvider).fetchQuote();
    } on Object {
      return null;
    }
  }
}

final petQuoteProvider = AsyncNotifierProvider<PetQuoteController, PetQuote?>(
  PetQuoteController.new,
);
