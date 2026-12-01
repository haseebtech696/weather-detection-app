import 'package:flutter/material.dart';

class WeatherTheme {
  /// Returns dynamic background gradient based on weather condition & night icon
  static LinearGradient getGradient(String condition, String iconCode) {
    final isNight = iconCode.contains('n');
    final cond = condition.toLowerCase();

    if (isNight) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF0F172A), // Midnight Dark Slate
          Color(0xFF1E1B4B), // Deep Indigo
          Color(0xFF31103F), // Twilight Violet
        ],
      );
    }

    if (cond.contains('clear') || cond.contains('sun')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF38BDF8), // Bright Azure
          Color(0xFF0284C7), // Deep Ocean Blue
          Color(0xFF1E3A8A), // Midnight Blue
        ],
      );
    }

    if (cond.contains('cloud')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF64748B), // Slate Grey
          Color(0xFF475569), // Dark Slate
          Color(0xFF1E293B), // Charcoal
        ],
      );
    }

    if (cond.contains('rain') || cond.contains('drizzle')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF334155), // Storm Slate
          Color(0xFF1E293B), // Deep Charcoal
          Color(0xFF0F172A), // Midnight
        ],
      );
    }

    if (cond.contains('thunder') || cond.contains('storm')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF4C1D95), // Deep Purple
          Color(0xFF1E1B4B), // Indigo Night
          Color(0xFF0F172A), // Midnight
        ],
      );
    }

    if (cond.contains('snow')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFBAE6FD), // Frost Blue
          Color(0xFF7DD3FC), // Ice Cyan
          Color(0xFF0284C7), // Sky Blue
        ],
      );
    }

    // Default Mist / Haze / Atmosphere
    return const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF475569), // Slate
        Color(0xFF334155), // Dark Slate
        Color(0xFF1E293B), // Charcoal
      ],
    );
  }

  /// Get icon representation for a given weather condition code or string
  static IconData getWeatherIcon(String condition, String iconCode) {
    final isNight = iconCode.contains('n');
    final cond = condition.toLowerCase();

    if (cond.contains('clear') || cond.contains('sun')) {
      return isNight ? Icons.nights_stay_rounded : Icons.wb_sunny_rounded;
    }
    if (cond.contains('cloud')) {
      return isNight ? Icons.cloud_queue_rounded : Icons.cloud_rounded;
    }
    if (cond.contains('rain') || cond.contains('drizzle')) {
      return Icons.grain_rounded;
    }
    if (cond.contains('thunder') || cond.contains('storm')) {
      return Icons.thunderstorm_rounded;
    }
    if (cond.contains('snow')) {
      return Icons.ac_unit_rounded;
    }
    if (cond.contains('mist') || cond.contains('fog') || cond.contains('haze')) {
      return Icons.cloud_sync_rounded;
    }

    return isNight ? Icons.nights_stay_rounded : Icons.wb_sunny_rounded;
  }

  /// Frosted glass decoration for cards
  static BoxDecoration glassDecoration({double opacity = 0.15, double radius = 24.0}) {
    return BoxDecoration(
      color: Colors.white.withOpacity(opacity),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Colors.white.withOpacity(opacity + 0.1),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 16,
          spreadRadius: -2,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
