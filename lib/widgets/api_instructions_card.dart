import 'package:flutter/material.dart';
import '../api/api_config.dart';

class ApiInstructionsCard extends StatelessWidget {
  const ApiInstructionsCard({super.key});

  static void showApiSetupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0F172A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: const BorderSide(color: Color(0xFF38BDF8), width: 1.5),
          ),
          title: const Row(
            children: [
              Icon(Icons.key_rounded, color: Colors.amberAccent, size: 28),
              SizedBox(width: 10),
              Text(
                'API Setup Guide',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'To connect real live weather data:',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 14),
                _buildStep(
                  '1',
                  'Get your free API Key from OpenWeatherMap (https://openweathermap.org/api) or WeatherAPI.',
                ),
                const SizedBox(height: 10),
                _buildStep(
                  '2',
                  'Open the file inside your project at:\nlib/api/api_config.dart',
                ),
                const SizedBox(height: 10),
                _buildStep(
                  '3',
                  'Replace "YOUR_API_KEY_HERE" with your actual API key string:\n\nstatic const String apiKey = \'your_key_here\';',
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    '💡 Note: The app automatically detects when your key is added and switches seamlessly from Demo Mode to Live API data!',
                    style: TextStyle(color: Colors.lightBlueAccent, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Got It!',
                style: TextStyle(
                  color: Color(0xFF38BDF8),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static Widget _buildStep(String num, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: const Color(0xFF38BDF8),
          child: Text(
            num,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isConfigured = ApiConfig.isApiKeyConfigured;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isConfigured
            ? Colors.green.withOpacity(0.2)
            : Colors.amber.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isConfigured
              ? Colors.greenAccent.withOpacity(0.4)
              : Colors.amberAccent.withOpacity(0.4),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isConfigured ? Icons.check_circle_rounded : Icons.info_outline_rounded,
            color: isConfigured ? Colors.greenAccent : Colors.amberAccent,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isConfigured
                  ? 'API Key Connected! Live data active.'
                  : 'Demo Mode — Tap to see how to add your API Key in lib/api/api_config.dart',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: () => showApiSetupDialog(context),
            icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 16),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
