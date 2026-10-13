import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_markup.dart';

final class MarkupAvatarPainter extends CustomPainter {
  const MarkupAvatarPainter({required this.markup});

  final AvatarMarkup markup;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(
      size.width / markup.viewBoxSize,
      size.height / markup.viewBoxSize,
    );
    final paint = Paint()..isAntiAlias = false;
    for (final fill in markup.fills) {
      paint.color = fill.color;
      canvas.drawPath(fill.path, paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(MarkupAvatarPainter oldDelegate) =>
      oldDelegate.markup != markup;
}
