import 'package:flutter/material.dart';
import 'package:mood_tracker/model/mood_entry.dart';
import 'package:mood_tracker/utils/app_colors.dart';
import 'package:mood_tracker/utils/extension/date_time_extension.dart';
import 'package:mood_tracker/widgets/recent_mood_card.dart';

class RecentMoods extends StatefulWidget {
  const RecentMoods({super.key, required this.moodsEntries});

  final ValueNotifier<List<MoodEntry>> moodsEntries;

  @override
  State<RecentMoods> createState() => _RecentMoodsState();
}

class _RecentMoodsState extends State<RecentMoods> {
  int? _selectedTimestampMs;

  void _onCardTap(MoodEntry mood) {
    final timestampMs = mood.timestamp!.millisecondsSinceEpoch;
    setState(() {
      _selectedTimestampMs = _selectedTimestampMs == timestampMs
          ? null
          : timestampMs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: const Text(
            'Recent Moods',
            style: TextStyle(
              fontSize: 20,
              decoration: TextDecoration.underline,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 24),
        ValueListenableBuilder<List<MoodEntry>>(
          valueListenable: widget.moodsEntries,
          builder: (context, entries, _) {
            if (entries.isEmpty) {
              return const SizedBox(
                height: 150,
                child: Center(
                  child: Text(
                    'Select a mood above to log your reflection.',
                    style: TextStyle(fontSize: 14, color: AppColors.bodyText),
                  ),
                ),
              );
            }
            final recentEntries = entries.take(7).toList();
            return SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: recentEntries.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final mood = recentEntries[index];
                  final timestampMs = mood.timestamp!.millisecondsSinceEpoch;
                  return RecentMoodCard(
                    date: mood.timestamp!.reflectionDateLabel,
                    mType: mood.mood,
                    isSelected: _selectedTimestampMs == timestampMs,
                    onTap: () => _onCardTap(mood),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
