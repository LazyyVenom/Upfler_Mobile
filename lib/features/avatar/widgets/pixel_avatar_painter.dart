import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_color.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_shapes.dart';
import 'package:upfler_mobile/shared/utils/lru_cache.dart';

const _gridSize = 32.0;
final _colors = <String, Color?>{};
final _shapes = LruCache<PixelAvatarConfig, List<AvatarShape>>(128);

final class PixelAvatarPainter extends CustomPainter {
  const PixelAvatarPainter({required this.config});

  final PixelAvatarConfig config;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / _gridSize, size.height / _gridSize);
    final paint = Paint()..isAntiAlias = false;
    final shapes = _shapes.putIfAbsent(config, () => buildAvatarShapes(config));
    for (final shape in shapes) {
      final color = _colors.putIfAbsent(
        shape.fill,
        () => parseAvatarHex(shape.fill),
      );
      if (color == null) continue;
      switch (shape) {
        case AvatarRect(:final x, :final y, :final w, :final h):
          final opacity = shape.opacity;
          paint.color = opacity == null
              ? color
              : color.withValues(alpha: opacity);
          canvas.drawRect(_cellRect(x, y, w, h), paint);
        case AvatarPolygon(:final points):
          paint.color = color;
          canvas.drawPath(_polygonPath(points), paint);
        case AvatarGroup(:final opacity, :final rects):
          paint.color = color.withValues(alpha: opacity);
          final path = Path();
          for (final (x, y, w, h) in rects) {
            path.addRect(_cellRect(x, y, w, h));
          }
          canvas.drawPath(path, paint);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(PixelAvatarPainter oldDelegate) =>
      oldDelegate.config != config;
}

Rect _cellRect(int x, int y, int w, int h) =>
    Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble());

Path _polygonPath(String points) {
  final path = Path();
  var first = true;
  for (final pair in points.split(' ')) {
    final comma = pair.indexOf(',');
    final x = double.parse(pair.substring(0, comma));
    final y = double.parse(pair.substring(comma + 1));
    if (first) {
      path.moveTo(x, y);
      first = false;
    } else {
      path.lineTo(x, y);
    }
  }
  return path..close();
}
