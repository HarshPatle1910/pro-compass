/// Current weather conditions.
class WeatherData {
  final double temperature; // Celsius
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final String condition; // e.g., "Clear", "Clouds", "Rain", "Snow"
  final String conditionIcon; // icon code
  final int humidity; // %
  final double windSpeed; // km/h or m/s
  final double pressure; // hPa
  final DateTime sunrise;
  final DateTime sunset;
  final double uvIndex;
  final String cityName;
  final double latitude;
  final double longitude;
  final List<HourlyForecast> hourlyForecasts;
  final List<DailyForecast> dailyForecasts;
  final DateTime lastUpdated;

  const WeatherData({
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    this.conditionIcon = '',
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.sunrise,
    required this.sunset,
    this.uvIndex = 0.0,
    this.cityName = 'Current Location',
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.hourlyForecasts = const [],
    this.dailyForecasts = const [],
    DateTime? lastUpdated,
  }) : lastUpdated = lastUpdated ?? sunrise;
}

/// Single hourly forecast entry.
class HourlyForecast {
  final DateTime time;
  final double temperature;
  final String condition;
  final String icon;
  final int humidity;
  final double windSpeed;

  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.condition,
    this.icon = '',
    this.humidity = 0,
    this.windSpeed = 0.0,
  });
}

/// Single daily forecast entry.
class DailyForecast {
  final DateTime date;
  final double tempMin;
  final double tempMax;
  final String condition;
  final String icon;
  final double uvIndexMax;
  final double windSpeedMax;
  final int humidity;
  final int precipitationProbability;

  const DailyForecast({
    required this.date,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    this.icon = '',
    this.uvIndexMax = 0.0,
    this.windSpeedMax = 0.0,
    this.humidity = 0,
    this.precipitationProbability = 0,
  });
}

/// Search result model for cities.
class CitySearchResult {
  final String name;
  final String region;
  final String country;
  final double latitude;
  final double longitude;

  const CitySearchResult({
    required this.name,
    required this.region,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  String get displayName =>
      region.isNotEmpty ? '$name, $region, $country' : '$name, $country';
}
