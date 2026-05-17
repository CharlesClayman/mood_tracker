import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class HappyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.happyIcon
      ..style = PaintingStyle.fill;

    final scale = size.width / 100.0;
    canvas.scale(scale, scale);

    canvas.drawCircle(const Offset(35, 40), 4, paint);
    canvas.drawCircle(const Offset(65, 40), 4, paint);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 4;
    paint.strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(30, 60);
    path.quadraticBezierTo(50, 80, 70, 60);
    canvas.drawPath(path, paint);

    paint.strokeWidth = 2;
    final brow1 = Path()
      ..moveTo(30, 32)
      ..quadraticBezierTo(35, 28, 40, 32);
    canvas.drawPath(brow1, paint);
    final brow2 = Path()
      ..moveTo(60, 32)
      ..quadraticBezierTo(65, 28, 70, 32);
    canvas.drawPath(brow2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
