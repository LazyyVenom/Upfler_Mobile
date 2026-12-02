import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';

final class AvatarLock {
  const AvatarLock.unlocked()
    : isUnlocked = true,
      badge = null,
      description = null;

  const AvatarLock.locked({required this.badge, required this.description})
    : isUnlocked = false;

  final bool isUnlocked;
  final String? badge;
  final String? description;
}

AvatarAsset? findAvatarItem(
  AvatarManifest? manifest,
  String slot,
  String slug,
) {
  final items = manifest?.itemsBySlot[slot];
  if (items == null) return null;
  for (final item in items) {
    if (item.slug == slug) return item;
  }
  return null;
}

AvatarLock avatarLockFor({
  required AvatarManifest? manifest,
  required String slot,
  required String slug,
}) {
  final item = findAvatarItem(manifest, slot, slug);
  if (item == null || item.isUnlocked) return const AvatarLock.unlocked();
  switch (item.tier) {
    case 'PREMIUM':
      return const AvatarLock.locked(
        badge: 'Staff',
        description: 'Reserved for staff accounts.',
      );
    case 'LEVEL':
      return AvatarLock.locked(
        badge: 'Lvl ${item.requiredValue}',
        description: 'Unlocks when you reach Level ${item.requiredValue}.',
      );
    case 'STREAK':
      return AvatarLock.locked(
        badge: '${item.requiredValue}d',
        description: 'Unlocks with a ${item.requiredValue}-day habit streak.',
      );
    default:
      return const AvatarLock.locked(
        badge: 'Locked',
        description: 'This item is currently locked.',
      );
  }
}

List<AvatarOption<T>> avatarOptionsFor<T extends Enum>({
  required AvatarManifest? manifest,
  required String slot,
  required List<AvatarOption<T>> all,
  required T current,
}) {
  final items = manifest?.itemsBySlot[slot];
  if (items == null) return all;
  return [
    for (final option in all)
      if (option.value == current ||
          items.any((item) => item.slug == option.value.name))
        option,
  ];
}
