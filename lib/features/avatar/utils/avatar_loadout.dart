import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';

PixelAvatarConfig? pixelConfigFromLoadout(Map<String, dynamic> loadout) {
  if (loadout.isEmpty) return null;
  try {
    return PixelAvatarConfig.fromJson(loadout);
  } on Object {
    return null;
  }
}
