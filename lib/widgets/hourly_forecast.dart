import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../theme/weather_theme.dart';

class HourlyForecastWidget extends StatelessWidget {
  final List<HourlyForecast> hourlyForecast;
  final bool isCelsius;

  const HourlyForecastWidget({
    super.key,
    required this.hourlyForecast,
    required this.isCelsius,
  });

  double _convertTemp(double c) => isCelsius ? c : (c * 9 / 5) + 32;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.access_time_filled_rounded, color: Colors.white70, size: 20),
              SizedBox(width: 8),
              Text(
                'HOURLY FORECAST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 124,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: hourlyForecast.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = hourlyForecast[index];
              final temp = _convertTemp(item.temperature).round();
              final isCurrent = index == 0;

              return Container(
                width: 76,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                decoration: WeatherTheme.glassDecoration(
                  opacity: isCurrent ? 0.28 : 0.14,
                  radius: 24,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.time,
                      style: TextStyle(
                        color: isCurrent ? Colors.white : Colors.white70,
                        fontSize: 13,
                        fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                    Icon(
                      WeatherTheme.getWeatherIcon(item.condition, item.icon),
                      color: isCurrent ? Colors.amberAccent : Colors.white,
                      size: 28,
                    ),
                    Text(
                      '$temp°',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
