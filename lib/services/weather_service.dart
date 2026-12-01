import 'dart:convert';
import 'package:http/http.dart' as http;
import '../api/api_config.dart';
import '../models/weather_model.dart';

class WeatherService {
  /// Fetch weather for a given city name.
  /// If [ApiConfig.apiKey] is not configured yet, returns demo mock weather data.
  Future<WeatherModel> fetchWeather(String cityName, {String units = 'metric'}) async {
    if (!ApiConfig.isApiKeyConfigured) {
      await Future.delayed(const Duration(milliseconds: 600));
      return WeatherModel.mock(city: cityName);
    }

    try {
      final currentUri = Uri.parse(
        '${ApiConfig.currentWeatherEndpoint}?q=$cityName&appid=${ApiConfig.apiKey}&units=$units',
      );

      final forecastUri = Uri.parse(
        '${ApiConfig.forecastEndpoint}?q=$cityName&appid=${ApiConfig.apiKey}&units=$units',
      );

      return await _fetchFromEndpoints(currentUri, forecastUri);
    } catch (e) {
      rethrow;
    }
  }

  /// Fetch weather using latitude and longitude coordinates.
  /// Uses the city name returned by the API response.
  Future<WeatherModel> fetchWeatherByLocation(
    double latitude,
    double longitude, {
    String units = 'metric',
  }) async {
    if (!ApiConfig.isApiKeyConfigured) {
      await Future.delayed(const Duration(milliseconds: 600));
      return WeatherModel.mock(city: 'Current Location');
    }

    try {
      final currentUri = Uri.parse(
        '${ApiConfig.currentWeatherEndpoint}?lat=$latitude&lon=$longitude&appid=${ApiConfig.apiKey}&units=$units',
      );

      final forecastUri = Uri.parse(
        '${ApiConfig.forecastEndpoint}?lat=$latitude&lon=$longitude&appid=${ApiConfig.apiKey}&units=$units',
      );

      return await _fetchFromEndpoints(currentUri, forecastUri);
    } catch (e) {
      rethrow;
    }
  }

  /// Helper to perform HTTP GET requests and parse response JSON
  Future<WeatherModel> _fetchFromEndpoints(Uri currentUri, Uri forecastUri) async {
    final currentResponse = await http.get(currentUri).timeout(
      const Duration(seconds: 10),
    );

    if (currentResponse.statusCode != 200) {
      final errorBody = jsonDecode(currentResponse.body);
      final message = errorBody['message'] ?? 'Failed to fetch weather data';
      throw Exception(message);
    }

    final currentJson = jsonDecode(currentResponse.body) as Map<String, dynamic>;

    Map<String, dynamic>? forecastJson;
    try {
      final forecastResponse = await http.get(forecastUri).timeout(
        const Duration(seconds: 10),
      );
      if (forecastResponse.statusCode == 200) {
        forecastJson = jsonDecode(forecastResponse.body) as Map<String, dynamic>;
      }
    } catch (_) {
      // Forecast endpoint fallback
    }

    return WeatherModel.fromOpenWeatherMapJson(
      currentJson,
      forecastJson: forecastJson,
    );
  }
}
