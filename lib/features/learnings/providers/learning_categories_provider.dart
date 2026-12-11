import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/learnings/data/learnings_repository.dart';

final learningCategoriesProvider = FutureProvider.autoDispose<List<String>>((
  ref,
) async {
  if (ref.watch(currentUsernameProvider) == null) return const [];
  try {
    return await ref.watch(learningsRepositoryProvider).categories();
  } on Object {
    return const [];
  }
}, retry: (_, _) => null);
