import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class BackgroundGradients extends StatelessWidget {
  const BackgroundGradients({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -100,
          left: -100,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.happyMesh,
            ),
          ),
        ),
        Positioned(
          bottom: -150,
          right: -100,
          child: Container(
            width: 500,
            height: 500,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.neutralMesh,
            ),
          ),
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 60, sigmaY: 60),
            child: Container(color: AppColors.transparent),
          ),
        ),
      ],
    );
  }
}
