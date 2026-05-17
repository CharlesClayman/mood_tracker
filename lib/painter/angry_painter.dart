import 'package:flutter/material.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class AngryPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 100.0;
    canvas.scale(scale, scale);

    final paint = Paint()
      ..color = AppColors.slate
      ..style = PaintingStyle.fill;

    canvas.drawCircle(const Offset(35, 45), 4, paint);
    canvas.drawCircle(const Offset(65, 45), 4, paint);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 4;
    paint.strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(35, 75);
    path.quadraticBezierTo(50, 60, 65, 75);
    canvas.drawPath(path, paint);

    paint.strokeWidth = 2;
    canvas.drawLine(const Offset(30, 38), const Offset(40, 42), paint);
    canvas.drawLine(const Offset(60, 42), const Offset(70, 38), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
