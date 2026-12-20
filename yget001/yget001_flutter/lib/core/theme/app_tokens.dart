import 'package:flutter/material.dart';

/// Footsteps of Time — Cinematic Glass Design System Tokens.
/// Single source of truth for palette, spacing (8 dp grid), radii, and glass rules.
class AppColors {
  AppColors._();

  // Deep midnight substrates
  static const Color midnightInk = Color(0xFF0B0B14);
  static const Color deepNavy = Color(0xFF101525);
  static const Color obsidian = Color(0xFF171827);

  // Accents
  static const Color electricViolet = Color(0xFF8B5CF6);
  static const Color auroraPurple = Color(0xFFA78BFA);
  static const Color softCyan = Color(0xFF67E8F9);
  static const Color mutedTeal = Color(0xFF2DD4BF);

  // Historical / Editorial
  static const Color antiqueGold = Color(0xFFD6B477);
  static const Color parchment = Color(0xFFE9DCC3);

  // Text hierarchy
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textMuted = Color(0xFF71717A);

  // Condition status colors
  static const Color statusGood = Color(0xFF2DD4BF);
  static const Color statusFair = Color(0xFFD6B477);
  static const Color statusNeedsAttention = Color(0xFFF59E0B);
  static const Color statusAtRisk = Color(0xFFF87171);
  static const Color statusUnknown = Color(0xFF71717A);

  // Emergency ONLY — never reuse for general badges or errors
  static const Color rescueRed = Color(0xFFEF4444);

  // Layer identity colors
  static const Color layerTime = antiqueGold;
  static const Color layerStories = parchment;
  static const Color layerMemories = electricViolet;
  static const Color layerHidden = softCyan;
  static const Color layerEmergency = rescueRed;

  // Background ambient mesh gradient
  static const LinearGradient canvasGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [midnightInk, deepNavy, Color(0xFF0D0F1B)],
    stops: [0.0, 0.55, 1.0],
  );
}

class AppSpacing {
  AppSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

class AppRadii {
  AppRadii._();

  static const double sm = 12;
  static const double md = 20;
  static const double lg = 28;
  static const double pill = 999;

  static final BorderRadius smBorder = BorderRadius.circular(sm);
  static final BorderRadius mdBorder = BorderRadius.circular(md);
  static final BorderRadius lgBorder = BorderRadius.circular(lg);
  static final BorderRadius pillBorder = BorderRadius.circular(pill);
}

class AppConfig {
  AppConfig._();

  /// Fallback Hyderabad center (Charminar) if GPS is unavailable/denied.
  static const double defaultLat = 17.3616;
  static const double defaultLng = 78.4747;
  static const String osmUserAgent =
      'FootstepsOfTimeApp/1.0 (https://github.com/footsteps-of-time; hackathon-et03)';
  static const String osmTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  static const String osmAttribution = 'Data from OpenStreetMap contributors';

  /// Heritage Dark Atlas map filter — deep slate land (#1E2327), sapphire water (#2A3D54),
  /// sage parks (#163832), muted antique-gold/bronze roads, and crisp parchment labels.
  static const List<double> mapMatrixMidnight = [
    0.18,
    -0.78,
    -0.28,
    0,
    238,
    -0.26,
    -0.12,
    -0.42,
    0,
    224,
    -0.46,
    -0.46,
    0.14,
    0,
    228,
    0,
    0,
    0,
    1,
    0,
  ];

  /// Warm Parchment Heritage Atlas map filter — soft antique cream & olive tones.
  static const List<double> mapMatrixParchment = [
    0.92,
    0.06,
    0.02,
    0,
    -6,
    0.04,
    0.86,
    0.04,
    0,
    -10,
    0.02,
    0.08,
    0.68,
    0,
    -14,
    0,
    0,
    0,
    1,
    0,
  ];

  static List<double>? mapColorMatrixForStyle(String style) => switch (style) {
    'midnight' => mapMatrixMidnight,
    'parchment' => mapMatrixParchment,
    _ => null,
  };

  static String mapStyleLabel(String style) => switch (style) {
    'midnight' => 'Midnight Atlas',
    'parchment' => 'Warm Parchment',
    _ => 'Classic Map',
  };

  static String nextMapStyle(String current) => switch (current) {
    'midnight' => 'parchment',
    'parchment' => 'classic',
    _ => 'midnight',
  };
}
