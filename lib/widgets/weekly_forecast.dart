import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../theme/weather_theme.dart';

class WeeklyForecastWidget extends StatelessWidget {
  final List<DailyForecast> dailyForecast;
  final bool isCelsius;

  const WeeklyForecastWidget({
    super.key,
    required this.dailyForecast,
    required this.isCelsius,
  });

  double _convertTemp(double c) => isCelsius ? c : (c * 9 / 5) + 32;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: WeatherTheme.glassDecoration(opacity: 0.15, radius: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.calendar_month_rounded, color: Colors.white70, size: 20),
              SizedBox(width: 8),
              Text(
                '7-DAY FORECAST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dailyForecast.length,
            separatorBuilder: (context, index) => Divider(
              color: Colors.white.withOpacity(0.1),
              height: 20,
            ),
            itemBuilder: (context, index) {
              final item = dailyForecast[index];
              final minTemp = _convertTemp(item.minTemp).round();
              final maxTemp = _convertTemp(item.maxTemp).round();

              return Row(
                children: [
                  // Day Name
                  SizedBox(
                    width: 70,
                    child: Text(
                      item.dayName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // Icon & Pop
                  SizedBox(
                    width: 72,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          WeatherTheme.getWeatherIcon(item.condition, item.icon),
                          color: Colors.white,
                          size: 24,
                        ),
                        if (item.pop > 20) ...[
                          const SizedBox(width: 4),
                          Text(
                            '${item.pop}%',
                            style: const TextStyle(
                              color: Colors.lightBlueAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Min Temp
                  Text(
                    '$minTemp°',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Temperature Bar
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (item.maxTemp - item.minTemp) / 20.0,
                        backgroundColor: Colors.white.withOpacity(0.15),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF38BDF8),
                        ),
                        minHeight: 6,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Max Temp
                  Text(
                    '$maxTemp°',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
