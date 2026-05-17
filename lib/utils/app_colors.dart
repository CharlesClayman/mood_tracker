import 'package:flutter/material.dart';

/// Central palette for the mood tracker app.
abstract final class AppColors {
  AppColors._();

  static const white = Color(0xFFFFFFFF);
  static const transparent = Colors.transparent;

  static const primary = Color(0xFF835500);
  static const seed = Color(0xFF805401);
  static const scaffold = Color(0xFFF9F9F9);

  static const bodyText = Color(0xFF514536);
  static const slate = Color(0xFF4E616A);

  static const happy = Color(0xFFFFB74D);
  static const neutral = Color(0xFFABB7FF);
  static const sad = Color.fromARGB(255, 6, 116, 170);
  static const angry = Color.fromARGB(255, 241, 8, 82);

  static const happyIcon = Color(0xFF714900);
  static const neutralIcon = Color(0xFF394687);
  static const angryIcon = Color(0xFF394687);

  static const navShadow = Color.fromRGBO(131, 85, 0, 0.1);
  static const cardElevation = Color.fromRGBO(131, 85, 0, 0.08);
  static const subtleShadow = Color.fromRGBO(0, 0, 0, 0.05);

  static Color get glassFill => white.withValues(alpha: 0.7);
  static Color get glassBorder => white.withValues(alpha: 0.2);
  static Color get glassBorderStrong => white.withValues(alpha: 0.4);
  static Color get bodyTextMuted => bodyText.withValues(alpha: 0.8);
  static Color get happyMesh => happy.withValues(alpha: 0.2);
  static Color get neutralMesh => neutral.withValues(alpha: 0.2);

  static Color moodRing(String moodType) => switch (moodType) {
    'Happy' => happy,
    'Neutral' => neutral,
    'Angry' => angry,
    _ => sad,
  };

  static Color moodTextColor(String moodType) => switch (moodType) {
    'Happy' => primary,
    'Neutral' => neutral,
    'Angry' => angry,
    'Sad' => sad,
    _ => slate,
  };
}
