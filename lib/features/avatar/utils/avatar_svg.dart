import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_shapes.dart';

String avatarDataUri(PixelAvatarConfig config) =>
    'data:image/svg+xml;utf8,${Uri.encodeComponent(avatarSvgMarkup(config))}';

String avatarSvgMarkup(PixelAvatarConfig config) =>
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" width="200" height="200" shape-rendering="crispEdges" style="image-rendering:pixelated;">${avatarShapesToMarkup(buildAvatarShapes(config))}</svg>';
