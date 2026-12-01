import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../theme/weather_theme.dart';

class WeatherDetailsGrid extends StatelessWidget {
  final WeatherModel weather;

  const WeatherDetailsGrid({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      childAspectRatio: 1.4,
      children: [
        _buildMetricCard(
          icon: Icons.water_drop_rounded,
          iconColor: Colors.lightBlueAccent,
          label: 'HUMIDITY',
          value: '${weather.humidity}%',
          subtitle: weather.humidity > 70 ? 'High Humidity' : 'Comfortable',
        ),
        _buildMetricCard(
          icon: Icons.air_rounded,
          iconColor: Colors.tealAccent,
          label: 'WIND SPEED',
          value: '${weather.windSpeed} km/h',
          subtitle: 'Gentle Breeze',
        ),
        _buildMetricCard(
          icon: Icons.compress_rounded,
          iconColor: Colors.orangeAccent,
          label: 'PRESSURE',
          value: '${weather.pressure} hPa',
          subtitle: 'Normal Range',
        ),
        _buildMetricCard(
          icon: Icons.wb_sunny_outlined,
          iconColor: Colors.amberAccent,
          label: 'UV INDEX',
          value: '${weather.uvIndex}',
          subtitle: weather.uvIndex > 5 ? 'Moderate Risk' : 'Low Risk',
        ),
        _buildMetricCard(
          icon: Icons.remove_red_eye_rounded,
          iconColor: Colors.purpleAccent,
          label: 'VISIBILITY',
          value: '${weather.visibility.toStringAsFixed(1)} km',
          subtitle: 'Clear View',
        ),
        _buildMetricCard(
          icon: Icons.wb_twilight_rounded,
          iconColor: Colors.deepOrangeAccent,
          label: 'SUNRISE / SUNSET',
          value: weather.sunriseTime,
          subtitle: 'Sunset: ${weather.sunsetTime}',
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: WeatherTheme.glassDecoration(opacity: 0.14, radius: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
