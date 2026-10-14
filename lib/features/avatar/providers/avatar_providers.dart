import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_repository.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/models/user_avatar.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_lock.dart';
import 'package:upfler_mobile/features/treasure/data/treasure_repository.dart';

class AvatarManifestController extends AsyncNotifier<AvatarManifest> {
  @override
  Future<AvatarManifest> build() {
    ref.watch(currentUsernameProvider);
    return ref.read(avatarRepositoryProvider).fetchManifest();
  }
}

final avatarManifestProvider =
    AsyncNotifierProvider<AvatarManifestController, AvatarManifest>(
      AvatarManifestController.new,
    );

class AvatarMeController extends AsyncNotifier<UserAvatar> {
  @override
  Future<UserAvatar> build() {
    ref.watch(currentUsernameProvider);
    return ref.read(avatarRepositoryProvider).fetchMe();
  }

  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  Future<void> save({
    required PixelAvatarConfig loadout,
    required String svgData,
  }) async {
    final username = ref.read(currentUsernameProvider);
    final saved = await ref
        .read(avatarRepositoryProvider)
        .saveMe(loadout: loadout, svgData: svgData);
    if (!_stillSignedInAs(username)) return;
    state = AsyncData(saved);
    await ref.read(sessionProvider.notifier).refreshUser();
  }
}

final avatarMeProvider = AsyncNotifierProvider<AvatarMeController, UserAvatar>(
  AvatarMeController.new,
);

class AvatarCardProgressController extends AsyncNotifier<AvatarCardProgress> {
  @override
  Future<AvatarCardProgress> build() async {
    ref.watch(currentUsernameProvider);
    final repo = ref.read(treasureRepositoryProvider);
    final me = await repo.fetchMe();
    final catalog = await repo.fetchCatalog();
    return (
      collected: me.cardCounts,
      required: {for (final card in catalog.cards) card.id: card.requiredCount},
    );
  }
}

final avatarCardProgressProvider =
    AsyncNotifierProvider.autoDispose<
      AvatarCardProgressController,
      AvatarCardProgress
    >(AvatarCardProgressController.new);
