import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';

const avatarCardsPerUnlock = 4;

typedef AvatarCardProgress = ({
  Map<String, int> collected,
  Map<String, int> required,
});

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
  AvatarCardProgress? cards,
}) {
  final item = findAvatarItem(manifest, slot, slug);
  if (item == null || item.isUnlocked) return const AvatarLock.unlocked();
  switch (item.tier) {
    case 'CARD':
      final cardId = '$slot:$slug';
      final count = cards?.collected[cardId] ?? 0;
      final required = cards?.required[cardId] ?? avatarCardsPerUnlock;
      return AvatarLock.locked(
        badge: '$count/$required',
        description:
            'Collect $required cards from Treasure Chests to unlock ($count/$required collected).',
      );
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

bool hasLockedCardItems(AvatarManifest manifest) {
  return manifest.itemsBySlot.values.any(
    (items) => items.any((item) => item.tier == 'CARD' && !item.isUnlocked),
  );
}
