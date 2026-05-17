import 'package:flutter/material.dart';
import 'package:mood_tracker/widgets/dashboard_bg.dart';
import 'package:mood_tracker/widgets/dashboard_content.dart';
import 'package:mood_tracker/widgets/navbar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [BackgroundGradients(), DashboardContent(), TopNavBar()],
      ),
    );
  }
}

