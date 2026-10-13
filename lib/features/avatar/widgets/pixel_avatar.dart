import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar_painter.dart';

final class PixelAvatar extends StatelessWidget {
  const PixelAvatar({required this.config, this.size = 120, super.key});

  final PixelAvatarConfig config;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        size: Size.square(size),
        painter: PixelAvatarPainter(config: config),
      ),
    );
  }
}
