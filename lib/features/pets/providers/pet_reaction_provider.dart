import 'package:flutter_riverpod/flutter_riverpod.dart';

class PetReactionController extends Notifier<int> {
  @override
  int build() => 0;

  void react() => state++;
}

final petReactionProvider = NotifierProvider<PetReactionController, int>(
  PetReactionController.new,
);
