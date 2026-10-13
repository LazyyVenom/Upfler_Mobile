import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';

class MyHabitsController extends AsyncNotifier<List<UserHabit>> {
  @override
  Future<List<UserHabit>> build() async {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) {
      return const [];
    }
    return ref.read(habitsRepositoryProvider).fetchMine();
  }
}

final myHabitsProvider =
    AsyncNotifierProvider<MyHabitsController, List<UserHabit>>(
      MyHabitsController.new,
    );
