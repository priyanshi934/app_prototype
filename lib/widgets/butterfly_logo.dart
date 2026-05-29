import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ButterflyLogo extends StatelessWidget {
  const ButterflyLogo({
    super.key,
    this.size = 80,
    this.color,
  });

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ButterflyPainter(color: color ?? AppColors.kPrimary),
      ),
    );
  }
}

class _ButterflyPainter extends CustomPainter {
  _ButterflyPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final center = Offset(size.width / 2, size.height / 2);
    final wingW = size.width * 0.38;
    final wingH = size.height * 0.32;

    void drawWing(bool left) {
      final sign = left ? -1.0 : 1.0;
      final path = Path();
      path.moveTo(center.dx, center.dy - size.height * 0.08);
      path.cubicTo(
        center.dx + sign * wingW * 0.2,
        center.dy - wingH * 1.1,
        center.dx + sign * wingW,
        center.dy - wingH * 0.5,
        center.dx + sign * wingW * 0.85,
        center.dy + wingH * 0.15,
      );
      path.cubicTo(
        center.dx + sign * wingW * 0.55,
        center.dy + wingH * 0.75,
        center.dx + sign * wingW * 0.15,
        center.dy + wingH * 0.45,
        center.dx,
        center.dy + size.height * 0.12,
      );
      path.close();
      canvas.drawPath(path, paint);

      final lower = Path();
      lower.moveTo(center.dx, center.dy + size.height * 0.02);
      lower.cubicTo(
        center.dx + sign * wingW * 0.15,
        center.dy + wingH * 0.35,
        center.dx + sign * wingW * 0.7,
        center.dy + wingH * 0.55,
        center.dx + sign * wingW * 0.65,
        center.dy + wingH * 0.95,
      );
      lower.cubicTo(
        center.dx + sign * wingW * 0.4,
        center.dy + wingH * 1.15,
        center.dx + sign * wingW * 0.1,
        center.dy + wingH * 0.65,
        center.dx,
        center.dy + size.height * 0.18,
      );
      lower.close();
      canvas.drawPath(lower, paint..color = color.withValues(alpha: 0.85));
    }

    drawWing(true);
    drawWing(false);

    final bodyPaint = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..strokeWidth = size.width * 0.04
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(center.dx, size.height * 0.22),
      Offset(center.dx, size.height * 0.78),
      bodyPaint,
    );

    final antennaPaint = Paint()
      ..color = color
      ..strokeWidth = size.width * 0.025
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(center.dx, size.height * 0.22),
      Offset(center.dx - size.width * 0.12, size.height * 0.08),
      antennaPaint,
    );
    canvas.drawLine(
      Offset(center.dx, size.height * 0.22),
      Offset(center.dx + size.width * 0.12, size.height * 0.08),
      antennaPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ButterflyPainter oldDelegate) =>
      oldDelegate.color != color;
}
