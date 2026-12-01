class HourlyForecast {
  final String time;
  final double temperature;
  final String condition;
  final String icon;

  HourlyForecast({
    required this.time,
    required this.temperature,
    required this.condition,
    required this.icon,
  });

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    // Standard OpenWeatherMap forecast item parsing fallback
    final main = json['main'] ?? {};
    final weather = (json['weather'] as List?)?.first ?? {};
    final dtTxt = json['dt_txt'] as String? ?? '';

    String timeFormatted = '12:00';
    if (dtTxt.contains(' ')) {
      final parts = dtTxt.split(' ')[1].split(':');
      timeFormatted = '${parts[0]}:${parts[1]}';
    }

    return HourlyForecast(
      time: timeFormatted,
      temperature: (main['temp'] as num?)?.toDouble() ?? 0.0,
      condition: weather['main'] as String? ?? 'Clear',
      icon: weather['icon'] as String? ?? '01d',
    );
  }
}

class DailyForecast {
  final String dayName;
  final String condition;
  final String icon;
  final double minTemp;
  final double maxTemp;
  final int pop; // probability of precipitation %

  DailyForecast({
    required this.dayName,
    required this.condition,
    required this.icon,
    required this.minTemp,
    required this.maxTemp,
    required this.pop,
  });
}

class WeatherModel {
  final String cityName;
  final String country;
  final double temp;
  final double tempMin;
  final double tempMax;
  final double feelsLike;
  final String mainCondition;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final double visibility;
  final double uvIndex;
  final String sunriseTime;
  final String sunsetTime;
  final List<HourlyForecast> hourlyForecast;
  final List<DailyForecast> dailyForecast;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.temp,
    required this.tempMin,
    required this.tempMax,
    required this.feelsLike,
    required this.mainCondition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.visibility,
    required this.uvIndex,
    required this.sunriseTime,
    required this.sunsetTime,
    required this.hourlyForecast,
    required this.dailyForecast,
  });

  /// Factory constructor to parse response from OpenWeatherMap API
  factory WeatherModel.fromOpenWeatherMapJson(
    Map<String, dynamic> currentJson, {
    Map<String, dynamic>? forecastJson,
  }) {
    final main = currentJson['main'] ?? {};
    final weatherList = (currentJson['weather'] as List?) ?? [];
    final weather = weatherList.isNotEmpty ? weatherList.first : {};
    final sys = currentJson['sys'] ?? {};
    final wind = currentJson['wind'] ?? {};

    // Parse hourly items from forecast payload if provided
    List<HourlyForecast> hourly = [];
    if (forecastJson != null && forecastJson['list'] != null) {
      final list = forecastJson['list'] as List;
      hourly = list.take(8).map((item) => HourlyForecast.fromJson(item)).toList();
    }

    // Convert epoch to readable time
    String formatTime(int epoch) {
      if (epoch == 0) return '--:--';
      final dt = DateTime.fromMillisecondsSinceEpoch(epoch * 1000, isUtc: true);
      final hour = dt.hour.toString().padLeft(2, '0');
      final minute = dt.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }

    return WeatherModel(
      cityName: currentJson['name'] as String? ?? 'Unknown City',
      country: sys['country'] as String? ?? '',
      temp: (main['temp'] as num?)?.toDouble() ?? 22.0,
      tempMin: (main['temp_min'] as num?)?.toDouble() ?? 18.0,
      tempMax: (main['temp_max'] as num?)?.toDouble() ?? 26.0,
      feelsLike: (main['feels_like'] as num?)?.toDouble() ?? 23.0,
      mainCondition: weather['main'] as String? ?? 'Clear',
      description: weather['description'] as String? ?? 'clear sky',
      iconCode: weather['icon'] as String? ?? '01d',
      humidity: (main['humidity'] as num?)?.toInt() ?? 65,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 3.6,
      pressure: (main['pressure'] as num?)?.toInt() ?? 1013,
      visibility: ((currentJson['visibility'] as num?)?.toDouble() ?? 10000.0) / 1000.0,
      uvIndex: 5.4, // OpenWeatherMap free API doesn't include UV in standard endpoint
      sunriseTime: formatTime(sys['sunrise'] as int? ?? 0),
      sunsetTime: formatTime(sys['sunset'] as int? ?? 0),
      hourlyForecast: hourly.isNotEmpty ? hourly : _getMockHourly(),
      dailyForecast: _getMockDaily(),
    );
  }

  /// Generator for rich realistic mock data for preview and demo testing
  factory WeatherModel.mock({String city = 'San Francisco'}) {
    return WeatherModel(
      cityName: city,
      country: 'US',
      temp: 24.5,
      tempMin: 18.0,
      tempMax: 27.2,
      feelsLike: 25.0,
      mainCondition: 'Clear',
      description: 'sunny and clear skies',
      iconCode: '01d',
      humidity: 58,
      windSpeed: 12.4,
      pressure: 1014,
      visibility: 10.0,
      uvIndex: 6.2,
      sunriseTime: '06:18',
      sunsetTime: '19:42',
      hourlyForecast: _getMockHourly(),
      dailyForecast: _getMockDaily(),
    );
  }

  static List<HourlyForecast> _getMockHourly() {
    return [
      HourlyForecast(time: 'Now', temperature: 24.5, condition: 'Clear', icon: '01d'),
      HourlyForecast(time: '14:00', temperature: 26.0, condition: 'Clear', icon: '01d'),
      HourlyForecast(time: '16:00', temperature: 25.4, condition: 'Clouds', icon: '02d'),
      HourlyForecast(time: '18:00', temperature: 23.1, condition: 'Clouds', icon: '03d'),
      HourlyForecast(time: '20:00', temperature: 20.5, condition: 'Clear', icon: '01n'),
      HourlyForecast(time: '22:00', temperature: 19.0, condition: 'Clear', icon: '01n'),
      HourlyForecast(time: '00:00', temperature: 18.2, condition: 'Mist', icon: '50n'),
      HourlyForecast(time: '02:00', temperature: 17.5, condition: 'Clear', icon: '01n'),
    ];
  }

  static List<DailyForecast> _getMockDaily() {
    return [
      DailyForecast(dayName: 'Today', condition: 'Sunny', icon: '01d', minTemp: 18.0, maxTemp: 27.2, pop: 10),
      DailyForecast(dayName: 'Mon', condition: 'Partly Cloudy', icon: '02d', minTemp: 17.5, maxTemp: 25.0, pop: 20),
      DailyForecast(dayName: 'Tue', condition: 'Rain Showers', icon: '10d', minTemp: 15.0, maxTemp: 21.4, pop: 75),
      DailyForecast(dayName: 'Wed', condition: 'Thunderstorm', icon: '11d', minTemp: 14.2, maxTemp: 19.8, pop: 90),
      DailyForecast(dayName: 'Thu', condition: 'Clearing', icon: '02d', minTemp: 16.0, maxTemp: 23.5, pop: 15),
      DailyForecast(dayName: 'Fri', condition: 'Sunny', icon: '01d', minTemp: 18.5, maxTemp: 28.0, pop: 5),
      DailyForecast(dayName: 'Sat', condition: 'Sunny', icon: '01d', minTemp: 19.0, maxTemp: 29.1, pop: 0),
    ];
  }
}
