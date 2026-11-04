import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';

final profilePostCountProvider = FutureProvider.autoDispose.family<int, String>(
  (ref, username) async {
    ref.watch(currentUsernameProvider);
    final page = await ref
        .read(socialRepositoryProvider)
        .fetchUserPosts(username, size: 1);
    return page.total;
  },
  retry: (_, _) => null,
);
