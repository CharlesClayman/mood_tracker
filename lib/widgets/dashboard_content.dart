import 'package:flutter/material.dart';
import 'package:mood_tracker/model/mood_entry.dart';
import 'package:mood_tracker/widgets/dashboard_content_header.dart';
import 'package:mood_tracker/widgets/glass_card.dart';
import 'package:mood_tracker/widgets/mood_selection.dart';
import 'package:mood_tracker/widgets/recent_reflection.dart';

class DashboardContent extends StatefulWidget {
  const DashboardContent({super.key});

  @override
  State<DashboardContent> createState() => _DashboardContentState();
}

class _DashboardContentState extends State<DashboardContent> {
  final ValueNotifier<List<MoodEntry>> moodsEntries =
      ValueNotifier<List<MoodEntry>>([]);

  void _onMoodSelected(MoodEntry mood) {
    moodsEntries.value = [
      MoodEntry(
        mood: mood.mood,
        timestamp: DateTime.now(),
        shadowColor: mood.shadowColor,
        textColor: mood.textColor,
      ),
      ...moodsEntries.value,
    ];
  }

  @override
  void dispose() {
    moodsEntries.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;
        return ListView(
          padding: EdgeInsets.only(
            top: 130, // Account for top nav
            bottom: 140, // Account for bottom nav
            left: isMobile ? 24 : 64,
            right: isMobile ? 24 : 64,
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1024),
                child: GlassCard(
                  padding: EdgeInsets.all(isMobile ? 32 : 64),
                  child: Column(
                    children: [
                      const DashboardContentHeader(),
                      const SizedBox(height: 48),
                      MoodSelection(onMoodSelected: _onMoodSelected),
                      const SizedBox(height: 48),
                      RecentReflections(moodsEntries: moodsEntries),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
