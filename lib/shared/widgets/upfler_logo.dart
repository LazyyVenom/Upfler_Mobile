import 'package:flutter/material.dart';

class UpflerLogo extends StatelessWidget {
  const UpflerLogo({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      label: 'Upfler logo',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _UpflerLogoPainter(
            tile: dark ? const Color(0xFFF4F4F5) : const Color(0xFF1B1B20),
            mark: dark ? const Color(0xFF101014) : const Color(0xFFFFFFFF),
            faded: dark ? const Color(0xFFB8B8BE) : const Color(0xFF8A8A90),
          ),
        ),
      ),
    );
  }
}

class _UpflerLogoPainter extends CustomPainter {
  const _UpflerLogoPainter({
    required this.tile,
    required this.mark,
    required this.faded,
  });

  final Color tile;
  final Color mark;
  final Color faded;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 1024;
    canvas.scale(scale);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, 1024, 1024),
        const Radius.circular(232),
      ),
      Paint()..color = tile,
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 96
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawLine(
      const Offset(330, 300),
      const Offset(330, 556),
      stroke..color = faded,
    );
    final path = Path()
      ..moveTo(330, 556)
      ..arcToPoint(
        const Offset(694, 556),
        radius: const Radius.circular(182),
        clockwise: false,
      )
      ..lineTo(694, 300)
      ..moveTo(604, 372)
      ..lineTo(694, 282)
      ..lineTo(784, 372);
    canvas.drawPath(path, stroke..color = mark);
  }

  @override
  bool shouldRepaint(_UpflerLogoPainter oldDelegate) =>
      oldDelegate.tile != tile ||
      oldDelegate.mark != mark ||
      oldDelegate.faded != faded;
}
