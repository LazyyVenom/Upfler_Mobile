import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/moderation/data/moderation_repository.dart';
import 'package:upfler_mobile/features/moderation/models/blocked_user.dart';

const blockedUsersPageSize = 100;

class BlockedUsersController extends AsyncNotifier<List<BlockedUser>> {
  final Set<String> _pending = {};

  ModerationRepository get _repository =>
      ref.read(moderationRepositoryProvider);

  @override
  Future<List<BlockedUser>> build() async {
    ref.watch(currentUsernameProvider);
    _pending.clear();
    final page = await _repository.fetchBlocked(size: blockedUsersPageSize);
    return page.items;
  }

  Future<void> unblock(String username) async {
    final current = state.value;
    if (current == null || _pending.contains(username)) return;
    _pending.add(username);
    state = AsyncData([
      for (final user in current)
        if (user.username != username) user,
    ]);
    try {
      await _repository.unblock(username);
    } catch (_) {
      if (ref.mounted) state = AsyncData(current);
      rethrow;
    } finally {
      _pending.remove(username);
    }
  }
}

final blockedUsersProvider =
    AsyncNotifierProvider.autoDispose<
      BlockedUsersController,
      List<BlockedUser>
    >(BlockedUsersController.new);
