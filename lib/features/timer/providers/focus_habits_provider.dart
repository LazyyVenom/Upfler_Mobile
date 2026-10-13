import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/habits/data/habits_repository.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';

final focusHabitsProvider = FutureProvider<List<UserHabit>>((ref) {
  ref.watch(currentUsernameProvider);
  return ref.watch(habitsRepositoryProvider).fetchMine();
});
