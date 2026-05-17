import 'dart:ui';

class MoodEntry {
  final String mood;
  final DateTime? timestamp;
  final Color shadowColor;
  final Color textColor;
  MoodEntry({
    required this.mood,
    this.timestamp,
    required this.shadowColor,
    required this.textColor,
  });
}
