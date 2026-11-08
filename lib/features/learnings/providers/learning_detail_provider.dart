import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/learnings/data/learnings_repository.dart';
import 'package:upfler_mobile/features/learnings/models/learning_detail.dart';

final learningDetailProvider = FutureProvider.autoDispose
    .family<LearningDetail, String>((ref, learningId) {
      ref.watch(currentUsernameProvider);
      return ref.watch(learningsRepositoryProvider).detail(learningId);
    }, retry: (_, _) => null);
