import 'package:flutter/material.dart';

/// Centralized color palette matching the reference screenshots.
class AppColors {
  AppColors._();

  // ── Primary backgrounds ──
  static const Color darkNavy = Color(0xFF111123);
  static const Color darkNavyLight = Color(0xFF121225);
  static const Color darkNavySurface = Color(0xFF1A1A2E);
  static const Color darkNavyCard = Color(0xFF1E1E35);
  static const Color pureBlack = Color(0xFF000000);

  // ── Light theme backgrounds ──
  static const Color lightBg = Color(0xFFF5F5F5);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFFAFAFA);

  // ── Accent colors ──
  static const Color cyanAccent = Color(0xFF00BCD4);
  static const Color blueAccent = Color(0xFF2196F3);
  static const Color brightBlue = Color(0xFF4A90D9);
  static const Color locationBlue = Color(0xFF3B7DD8);

  // ── Text colors ──
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9E9EB8);
  static const Color textMuted = Color(0xFF6B6B80);
  static const Color textDark = Color(0xFF1A1A2E);

  // ── Status colors ──
  static const Color sensorExcellent = Color(0xFF4CAF50);
  static const Color sensorError = Color(0xFFE53935);
  static const Color sensorUnavailable = Color(0xFF757575);
  static const Color warningAmber = Color(0xFFFFA726);

  // ── Compass colors ──
  static const Color needleRed = Color(0xFFE53935);
  static const Color needleWhite = Color(0xFFE0E0E0);
  static const Color needleBlue = Color(0xFF42A5F5);
  static const Color compassRingOrange = Color(0xFFC88A3C);
  static const Color compassRingGray = Color(0xFF9E9E9E);
  static const Color compassRingSilver = Color(0xFFBDBDBD);
  static const Color nightRed = Color(0xFFCC3333);
  static const Color nightRedDim = Color(0xFF882222);

  // ── Button colors ──
  static const Color copyPurple = Color(0xFF7C4DFF);
  static const Color shareGreen = Color(0xFF4CAF50);
  static const Color sharePinRed = Color(0xFFE53935);
  static const Color fabBlue = Color(0xFF3B7DD8);

  // ── Navigation ──
  static const Color navBarBg = Color(0xFF0D0D1F);
  static const Color navSelected = Color(0xFF00BCD4);
  static const Color navUnselected = Color(0xFF6B6B80);

  // ── Drawer ──
  static const Color drawerHeaderStart = Color(0xFF00BCD4);
  static const Color drawerHeaderEnd = Color(0xFF42A5F5);

  // ── Dividers / borders ──
  static const Color divider = Color(0xFF2A2A3E);
  static const Color dividerLight = Color(0xFFE0E0E0);

  // ── Checkbox / switch ──
  static const Color checkboxActive = Color(0xFF2196F3);
  static const Color checkboxInactive = Color(0xFF555570);
}
