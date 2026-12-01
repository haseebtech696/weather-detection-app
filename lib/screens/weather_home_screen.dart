import 'package:flutter/material.dart';
import '../location_service.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../theme/weather_theme.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/hourly_forecast.dart';
import '../widgets/weekly_forecast.dart';
import '../widgets/weather_details_grid.dart';
import '../widgets/weather_header.dart';

class WeatherHomeScreen extends StatefulWidget {
  const WeatherHomeScreen({super.key});

  @override
  State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final LocationService _locationService = LocationService();

  WeatherModel? _weather;
  bool _isLoading = true;
  String _currentCity = 'San Francisco';
  bool _isCelsius = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchWeatherForCurrentLocationOnStart();
  }

  /// Automatically fetch weather for current location on app startup
  Future<void> _fetchWeatherForCurrentLocationOnStart() async {
    await _loadCurrentLocationWeather(fallbackToCityIfFailed: true);
  }

  /// Load weather using GPS location
  Future<void> _loadCurrentLocationWeather({bool fallbackToCityIfFailed = false}) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final position = await _locationService.getCurrentPosition();
      final weatherData = await _weatherService.fetchWeatherByLocation(
        position.latitude,
        position.longitude,
        units: _isCelsius ? 'metric' : 'imperial',
      );

      setState(() {
        _weather = weatherData;
        _currentCity = weatherData.cityName;
        _isLoading = false;
      });
    } catch (e) {
      final cleanMsg = e.toString().replaceAll('Exception: ', '');

      if (fallbackToCityIfFailed) {
        // Fallback to default city search if location permission is denied or GPS is off
        await _loadWeatherByCity(_currentCity, showSnackbarOnError: false);
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = cleanMsg;
        });
      }
    }
  }

  /// Load weather by city name
  Future<void> _loadWeatherByCity(String city, {bool showSnackbarOnError = true}) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final weatherData = await _weatherService.fetchWeather(
        city,
        units: _isCelsius ? 'metric' : 'imperial',
      );
      setState(() {
        _weather = weatherData;
        _currentCity = city;
        _isLoading = false;
      });
    } catch (e) {
      final cleanMsg = e.toString().replaceAll('Exception: ', '');
      setState(() {
        _isLoading = false;
        _errorMessage = cleanMsg;
      });
    }
  }

  void _toggleUnit() {
    setState(() {
      _isCelsius = !_isCelsius;
    });
    if (_weather != null) {
      _loadWeatherByCity(_weather!.cityName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final condition = _weather?.mainCondition ?? 'Clear';
    final iconCode = _weather?.iconCode ?? '01d';

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: WeatherTheme.getGradient(condition, iconCode),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            color: const Color(0xFF38BDF8),
            backgroundColor: const Color(0xFF0F172A),
            onRefresh: () => _loadCurrentLocationWeather(fallbackToCityIfFailed: true),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Clean Header with City, Date & Controls
                  WeatherHeader(
                    cityName: _weather?.cityName ?? _currentCity,
                    country: _weather?.country ?? '',
                    isCelsius: _isCelsius,
                    onToggleUnit: _toggleUnit,
                    onSearchCity: (city) => _loadWeatherByCity(city),
                    onUseCurrentLocation: () => _loadCurrentLocationWeather(fallbackToCityIfFailed: false),
                    onRefresh: () => _loadCurrentLocationWeather(fallbackToCityIfFailed: true),
                  ),

                  const SizedBox(height: 20),

                  if (_isLoading)
                    const SizedBox(
                      height: 400,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      ),
                    )
                  else if (_weather != null) ...[
                    // Hero Current Weather Card
                    CurrentWeatherCard(
                      weather: _weather!,
                      isCelsius: _isCelsius,
                    ),

                    const SizedBox(height: 24),

                    // Hourly Forecast Horizontal List
                    HourlyForecastWidget(
                      hourlyForecast: _weather!.hourlyForecast,
                      isCelsius: _isCelsius,
                    ),

                    const SizedBox(height: 24),

                    // Weather Details Grid (Humidity, Wind, UV, Pressure)
                    WeatherDetailsGrid(weather: _weather!),

                    const SizedBox(height: 24),

                    // 7-Day Forecast Card
                    WeeklyForecastWidget(
                      dailyForecast: _weather!.dailyForecast,
                      isCelsius: _isCelsius,
                    ),

                    const SizedBox(height: 32),
                  ] else ...[
                    // Error State Container
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: WeatherTheme.glassDecoration(opacity: 0.2),
                      child: Column(
                        children: [
                          const Icon(Icons.cloud_off_rounded, size: 60, color: Colors.white70),
                          const SizedBox(height: 16),
                          Text(
                            _errorMessage ?? 'Could not load weather data.',
                            style: const TextStyle(color: Colors.white, fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () => _loadCurrentLocationWeather(fallbackToCityIfFailed: false),
                                icon: const Icon(Icons.my_location),
                                label: const Text('Use Location'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF38BDF8),
                                  foregroundColor: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              OutlinedButton.icon(
                                onPressed: () => _loadWeatherByCity(_currentCity),
                                icon: const Icon(Icons.refresh),
                                label: const Text('Retry City'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.white54),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
