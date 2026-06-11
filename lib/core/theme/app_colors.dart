import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color background = Color(0xFF0A1628);
  static const Color surface = Color(0xFF132238);
  static const Color surfaceLight = Color(0xFF1C2F4A);
  static const Color primary = Color(0xFF1B8F5A);
  static const Color primaryDark = Color(0xFF0F6B42);
  static const Color gold = Color(0xFFFFC857);
  static const Color goldLight = Color(0xFFFFE08A);
  static const Color accent = Color(0xFFE85D4C);
  static const Color textPrimary = Color(0xFFF5F7FA);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color border = Color(0xFF2A3F5F);
  static const Color ballUnselected = Color(0xFF1E3352);
  static const Color ballSelected = Color(0xFFFFC857);
  static const Color ballWinning = Color(0xFF22C55E);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1B8F5A), Color(0xFF0F6B42)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFE08A), Color(0xFFFFC857), Color(0xFFE6A817)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C2F4A), Color(0xFF132238)],
  );
}
