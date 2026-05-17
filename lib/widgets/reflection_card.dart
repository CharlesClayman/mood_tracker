import 'package:flutter/material.dart';
import 'package:mood_tracker/painter/angry_painter.dart';
import 'package:mood_tracker/painter/happy_painter.dart';
import 'package:mood_tracker/painter/neutral_painter.dart';
import 'package:mood_tracker/painter/sad_painter.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class ReflectionCard extends StatelessWidget {
  static const double _baseWidth = 128;
  static const double _baseHeight = 130;
  static const double _selectedScale = 1.1;

  final String date;
  final String mType;
  final bool isSelected;
  final VoidCallback onTap;

  const ReflectionCard({
    super.key,
    required this.date,
    required this.mType,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ringColor = AppColors.moodRing(mType);
    final iconChild = CustomPaint(
      size: Size(isSelected ? 36 : 32, isSelected ? 36 : 32),
      painter: switch (mType) {
        'Happy' => HappyPainter(),
        'Neutral' => NeutralPainter(),
        'Angry' => AngryPainter(),
        _ => SadPainter(),
      },
    );

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: isSelected ? _selectedScale : 1,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.center,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          width: _baseWidth,
          height: _baseHeight,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.white : AppColors.glassFill,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.glassBorderStrong,
              width: isSelected ? 2.5 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.28),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                    const BoxShadow(
                      color: AppColors.subtleShadow,
                      blurRadius: 6,
                    ),
                  ]
                : const [
                    BoxShadow(color: AppColors.subtleShadow, blurRadius: 4),
                  ],
          ),
          child: Column(
            children: [
              Text(
                date,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isSelected ? 11 : 10,
                  height: 1.2,
                  color: isSelected ? AppColors.primary : AppColors.bodyText,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: isSelected ? 52 : 48,
                height: isSelected ? 52 : 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ringColor.withValues(alpha: isSelected ? 0.28 : 0.2),
                ),
                child: Center(child: iconChild),
              ),
              const Spacer(),
              Container(
                height: isSelected ? 5 : 4,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ringColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
