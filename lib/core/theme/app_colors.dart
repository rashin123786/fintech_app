import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand Colors ──────────────────────────────────────────────────────────
  static const Color brand = Color(0xFF00C896); // Emerald green
  static const Color brandDark = Color(0xFF00A87E);
  static const Color brandDeep = Color(0xFF007A5C);

  // ── Light Theme ───────────────────────────────────────────────────────────
  static const Color primaryLight = Color(0xFF00C896);
  static const Color primaryContainerLight = Color(0xFFD0F5EB);
  static const Color accentLight = Color(0xFF6C63FF);
  static const Color accentContainerLight = Color(0xFFEAE8FF);
  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color onSurfaceLight = Color(0xFF0D1117);
  static const Color subtextLight = Color(0xFF6B7280);
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color inputFillLight = Color(0xFFF9FAFB);
  static const Color dividerLight = Color(0xFFE5E7EB);

  // Status colors light
  static const Color successLight = Color(0xFF00C896);
  static const Color warningLight = Color(0xFFF59E0B);
  static const Color errorLight = Color(0xFFEF4444);

  // ── Dark Theme ────────────────────────────────────────────────────────────
  static const Color primaryDark = Color(0xFF00C896);
  static const Color primaryContainerDark = Color(0xFF003D2E);
  static const Color accentDark = Color(0xFF7C74FF);
  static const Color accentContainerDark = Color(0xFF1E1A4A);
  static const Color backgroundDark = Color(0xFF0A0E1A);
  static const Color surfaceDark = Color(0xFF131929);
  static const Color cardDark = Color(0xFF1A2236);
  static const Color onSurfaceDark = Color(0xFFF0F2F5);
  static const Color subtextDark = Color(0xFF8B95A8);
  static const Color borderDark = Color(0xFF2A3347);
  static const Color inputFillDark = Color(0xFF1A2236);
  static const Color dividerDark = Color(0xFF2A3347);

  // Status colors dark
  static const Color successDark = Color(0xFF00C896);
  static const Color warningDark = Color(0xFFF59E0B);

  // ── Shared ────────────────────────────────────────────────────────────────
  static const Color errorColor = Color(0xFFEF4444);
  static const Color successColor = Color(0xFF00C896);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color pendingColor = Color(0xFFF59E0B);
  static const Color processingColor = Color(0xFF6C63FF);
  static const Color completedColor = Color(0xFF00C896);
  static const Color failedColor = Color(0xFFEF4444);
  static const Color refundedColor = Color(0xFF8B95A8);

  // Glassmorphism
  static Color glassLight = Colors.white.withValues(alpha: 0.7);
  static Color glassDark = const Color(0xFF1A2236).withValues(alpha: 0.8);
  static Color glassBorderLight = Colors.white.withValues(alpha: 0.5);
  static Color glassBorderDark = const Color(0xFF2A3347).withValues(alpha: 0.6);

  // Gradient
  static const LinearGradient brandGradient = LinearGradient(
    colors: [Color(0xFF00C896), Color(0xFF00A87E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradientLight = LinearGradient(
    colors: [Color(0xFF00C896), Color(0xFF6C63FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradientDark = LinearGradient(
    colors: [Color(0xFF003D2E), Color(0xFF1E1A4A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
