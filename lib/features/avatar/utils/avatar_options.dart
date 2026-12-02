import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';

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
