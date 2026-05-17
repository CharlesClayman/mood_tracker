import 'package:flutter/material.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class NeutralPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 100.0;
    canvas.scale(scale, scale);

    final paint = Paint()
      ..color = AppColors.neutralIcon
      ..style = PaintingStyle.fill;

    canvas.drawCircle(const Offset(35, 45), 4, paint);
    canvas.drawCircle(const Offset(65, 45), 4, paint);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 4;
    paint.strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(35, 65), const Offset(65, 65), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
