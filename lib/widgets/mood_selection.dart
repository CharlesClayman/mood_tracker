import 'package:flutter/material.dart';
import 'package:mood_tracker/model/mood_entry.dart';
import 'package:mood_tracker/painter/happy_painter.dart';
import 'package:mood_tracker/utils/app_colors.dart';
import 'package:mood_tracker/widgets/mood_button.dart'; 

class MoodSelection extends StatelessWidget {
  const MoodSelection({super.key, required this.onMoodSelected});

  final void Function(MoodEntry mood) onMoodSelected;

  static final List<MoodEntry> _availableMoods = [
    MoodEntry(
      mood: 'Happy',
      shadowColor: AppColors.happy,
      textColor: AppColors.moodTextColor('Happy'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 48,
          runSpacing: 48,
          children: _availableMoods
              .map(
                (mood) => MoodButton(
                  onTap: () => onMoodSelected(mood),
                  title: mood.mood,
                  shadowColor: mood.shadowColor,
                  textColor: mood.textColor,
                  child: CustomPaint(
                    size: const Size(80, 80),
                    painter:HappyPainter(),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
