import 'package:flutter/material.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class DashboardContentHeader extends StatelessWidget {
  const DashboardContentHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;
        return Column(
          children: [
            Text(
              'How are you feeling today?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 28 : 32,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Take a moment to check in with yourself.',
              style: TextStyle(fontSize: 18, color: AppColors.bodyTextMuted),
            ),
          ],
        );
      },
    );
  }
}
