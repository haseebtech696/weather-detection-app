import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../theme/weather_theme.dart';

class CurrentWeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final bool isCelsius;

  const CurrentWeatherCard({
    super.key,
    required this.weather,
    required this.isCelsius,
  });

  double _convertTemp(double celsius) {
    if (isCelsius) return celsius;
    return (celsius * 9 / 5) + 32;
  }

  @override
  Widget build(BuildContext context) {
    final tempVal = _convertTemp(weather.temp).round();
    final highVal = _convertTemp(weather.tempMax).round();
    final lowVal = _convertTemp(weather.tempMin).round();
    final feelsLikeVal = _convertTemp(weather.feelsLike).round();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: WeatherTheme.glassDecoration(opacity: 0.18, radius: 32),
      child: Column(
        children: [
          // Weather Icon with soft glowing aura
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.15),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),
              Icon(
                WeatherTheme.getWeatherIcon(
                  weather.mainCondition,
                  weather.iconCode,
                ),
                size: 90,
                color: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Large Temperature Display
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$tempVal',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 76,
                  fontWeight: FontWeight.w800,
                  height: 1.0,
                  letterSpacing: -2,
                ),
              ),
              Text(
                isCelsius ? '°C' : '°F',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Weather Condition Tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              weather.description.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // High / Low & Feels like stats
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  const Icon(Icons.arrow_upward_rounded, color: Colors.amberAccent, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    'H: $highVal°',
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Row(
                children: [
                  const Icon(Icons.arrow_downward_rounded, color: Colors.cyanAccent, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    'L: $lowVal°',
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Row(
                children: [
                  const Icon(Icons.thermostat_rounded, color: Colors.white70, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    'Feels $feelsLikeVal°',
                    style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
