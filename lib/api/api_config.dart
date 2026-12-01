/// API Configuration File for the Weather App
///
/// Instructions for setting up your Weather API:
/// 1. Sign up for a free API key at OpenWeatherMap (https://openweathermap.org/api)
///    or WeatherAPI (https://www.weatherapi.com/).
/// 2. Paste your API key in [apiKey] below.
/// 3. If you use a custom API or different provider, adjust [baseUrl] or [currentWeatherEndpoint].
///
/// When [apiKey] is empty or set to 'YOUR_API_KEY_HERE', the app operates in
/// interactive Demo / Mock mode so you can preview the UI immediately!
class ApiConfig {
  /// Insert your Weather API Key here:
  static const String apiKey = 'd6db2f2bcebb07f8b0ac0c273d9602a8';

  /// Base URL for the weather service provider.
  /// Default: OpenWeatherMap (https://api.openweathermap.org/data/2.5)
  /// Alternative example: 'https://api.weatherapi.com/v1'
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// Endpoint for current weather:
  static const String currentWeatherEndpoint = '$baseUrl/weather';

  /// Endpoint for 5-day / 3-hour forecast:
  static const String forecastEndpoint = '$baseUrl/forecast';

  /// Temperature units: 'metric' (Celsius) or 'imperial' (Fahrenheit)
  static const String defaultUnits = 'metric';

  /// Helper to check if a valid API key has been provided by the user.
  static bool get isApiKeyConfigured {
    return apiKey.isNotEmpty &&
        apiKey != 'YOUR_API_KEY_HERE' &&
        apiKey != 'YOUR_API_KEY';
  }
}
