import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart';
import '../../domain/model/weather_data.dart';

/// Abstract weather service interface.
abstract class WeatherService {
  Future<WeatherData> getCurrentWeather(double lat, double lon, {String? cityName});
  Future<List<CitySearchResult>> searchCities(String query);
}

/// Real weather service utilizing Open-Meteo API (free, no API key required).
class RealWeatherService implements WeatherService {
  final http.Client _client;

  RealWeatherService({http.Client? client}) : _client = client ?? http.Client();

  @override
  Future<WeatherData> getCurrentWeather(double lat, double lon, {String? cityName}) async {
    final uri = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?'
      'latitude=$lat&longitude=$lon&'
      'current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,surface_pressure,wind_speed_10m&'
      'hourly=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m&'
      'daily=weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max,wind_speed_10m_max,precipitation_probability_max&'
      'timezone=auto',
    );

    final response = await _client.get(uri).timeout(const Duration(seconds: 12));

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch weather data (code ${response.statusCode})');
    }

    final decoded = json.decode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected weather response format.');
    }
    final data = decoded;
    final current = data['current'] as Map<String, dynamic>? ?? {};
    final hourly = data['hourly'] as Map<String, dynamic>? ?? {};
    final daily = data['daily'] as Map<String, dynamic>? ?? {};

    // Get city name via geocoding if not provided
    String resolvedCity = cityName ?? '';
    if (resolvedCity.isEmpty) {
      try {
        final placemarks = await placemarkFromCoordinates(lat, lon);
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          final locality = place.locality ?? place.subAdministrativeArea ?? place.administrativeArea ?? '';
          final country = place.country ?? '';
          resolvedCity = locality.isNotEmpty ? '$locality, $country' : country;
        }
      } catch (_) {
        resolvedCity = 'Lat: ${lat.toStringAsFixed(2)}, Lon: ${lon.toStringAsFixed(2)}';
      }
    }
    if (resolvedCity.isEmpty) resolvedCity = 'Location (${lat.toStringAsFixed(2)}, ${lon.toStringAsFixed(2)})';

    // Parse current conditions
    final temp = (current['temperature_2m'] as num?)?.toDouble() ?? 20.0;
    final feels = (current['apparent_temperature'] as num?)?.toDouble() ?? temp;
    final humidity = (current['relative_humidity_2m'] as num?)?.toInt() ?? 50;
    final windSpeed = (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0;
    final pressure = (current['surface_pressure'] as num?)?.toDouble() ?? 1013.25;
    final code = (current['weather_code'] as num?)?.toInt() ?? 0;
    final conditionStr = _wmoCodeToCondition(code);

    // Daily max / min for today
    final dailyMaxes = (daily['temperature_2m_max'] as List?)?.cast<num>() ?? [];
    final dailyMines = (daily['temperature_2m_min'] as List?)?.cast<num>() ?? [];
    final sunrises = (daily['sunrise'] as List?)?.cast<String>() ?? [];
    final sunsets = (daily['sunset'] as List?)?.cast<String>() ?? [];
    final uvMaxes = (daily['uv_index_max'] as List?)?.cast<num>() ?? [];
    final dailyCodes = (daily['weather_code'] as List?)?.whereType<num>().toList() ?? [];
    final dailyWindMaxes = (daily['wind_speed_10m_max'] as List?)?.whereType<num>().toList() ?? [];
    final dailyPrecipProb =
        (daily['precipitation_probability_max'] as List?)?.whereType<num>().toList() ?? [];

    final tempMaxToday = dailyMaxes.isNotEmpty ? dailyMaxes[0].toDouble() : temp + 2;
    final tempMinToday = dailyMines.isNotEmpty ? dailyMines[0].toDouble() : temp - 2;

    DateTime sunriseDt = DateTime.now();
    DateTime sunsetDt = DateTime.now().add(const Duration(hours: 12));
    if (sunrises.isNotEmpty && sunrises[0].isNotEmpty) {
      sunriseDt = DateTime.tryParse(sunrises[0]) ?? sunriseDt;
    }
    if (sunsets.isNotEmpty && sunsets[0].isNotEmpty) {
      sunsetDt = DateTime.tryParse(sunsets[0]) ?? sunsetDt;
    }

    final uvToday = uvMaxes.isNotEmpty ? uvMaxes[0].toDouble() : 3.5;

    // Parse hourly forecast (take next 24 hours)
    final hourlyTimes = (hourly['time'] as List?)?.cast<String>() ?? [];
    final hourlyTemps = (hourly['temperature_2m'] as List?)?.cast<num>() ?? [];
    final hourlyCodes = (hourly['weather_code'] as List?)?.cast<num>() ?? [];
    final hourlyHumidity = (hourly['relative_humidity_2m'] as List?)?.cast<num>() ?? [];
    final hourlyWind = (hourly['wind_speed_10m'] as List?)?.cast<num>() ?? [];

    final List<HourlyForecast> hourlyList = [];
    final now = DateTime.now();
    for (int i = 0; i < hourlyTimes.length && hourlyList.length < 24; i++) {
      final t = DateTime.tryParse(hourlyTimes[i]);
      if (t != null && t.isAfter(now.subtract(const Duration(hours: 1)))) {
        hourlyList.add(HourlyForecast(
          time: t,
          temperature: hourlyTemps.length > i ? hourlyTemps[i].toDouble() : temp,
          condition: _wmoCodeToCondition(hourlyCodes.length > i ? hourlyCodes[i].toInt() : 0),
          humidity: hourlyHumidity.length > i ? hourlyHumidity[i].toInt() : 50,
          windSpeed: hourlyWind.length > i ? hourlyWind[i].toDouble() : 0.0,
        ));
      }
    }

    // Parse daily forecast (up to 7 days)
    final List<DailyForecast> dailyList = [];
    final dates = (daily['time'] as List?)?.cast<String>() ?? [];
    for (int i = 0; i < dates.length && i < 7; i++) {
      final d = DateTime.tryParse(dates[i]);
      if (d != null) {
        dailyList.add(DailyForecast(
          date: d,
          tempMin: dailyMines.length > i ? dailyMines[i].toDouble() : tempMinToday,
          tempMax: dailyMaxes.length > i ? dailyMaxes[i].toDouble() : tempMaxToday,
          condition: _wmoCodeToCondition(dailyCodes.length > i ? dailyCodes[i].toInt() : 0),
          uvIndexMax: uvMaxes.length > i ? uvMaxes[i].toDouble() : 0.0,
          windSpeedMax: dailyWindMaxes.length > i ? dailyWindMaxes[i].toDouble() : 0.0,
          precipitationProbability:
              dailyPrecipProb.length > i ? dailyPrecipProb[i].round().clamp(0, 100) : 0,
        ));
      }
    }

    return WeatherData(
      temperature: temp,
      feelsLike: feels,
      tempMin: tempMinToday,
      tempMax: tempMaxToday,
      condition: conditionStr,
      humidity: humidity,
      windSpeed: windSpeed,
      pressure: pressure,
      sunrise: sunriseDt,
      sunset: sunsetDt,
      uvIndex: uvToday,
      cityName: resolvedCity,
      latitude: lat,
      longitude: lon,
      hourlyForecasts: hourlyList,
      dailyForecasts: dailyList,
      lastUpdated: DateTime.now(),
    );
  }

  @override
  Future<List<CitySearchResult>> searchCities(String query) async {
    if (query.trim().isEmpty) return [];

    final uri = Uri.parse(
      'https://geocoding-api.open-meteo.com/v1/search?name=${Uri.encodeComponent(query.trim())}&count=10&language=en&format=json',
    );

    final response = await _client.get(uri).timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      throw Exception('City search failed (code ${response.statusCode})');
    }

    final decoded = json.decode(response.body);
    if (decoded is! Map<String, dynamic>) {
      return [];
    }
    final results = decoded['results'] as List?;
    if (results == null) return [];

    final parsed = <CitySearchResult>[];
    for (final item in results) {
      if (item is! Map<String, dynamic>) continue;
      final lat = item['latitude'];
      final lon = item['longitude'];
      if (lat is! num || lon is! num) continue;
      final name = (item['name'] as String? ?? '').trim();
      if (name.isEmpty) continue;
      parsed.add(CitySearchResult(
        name: name,
        region: item['admin1'] as String? ?? '',
        country: item['country'] as String? ?? '',
        latitude: lat.toDouble(),
        longitude: lon.toDouble(),
      ));
    }
    return parsed;
  }

  String _wmoCodeToCondition(int code) {
    switch (code) {
      case 0:
        return 'Clear';
      case 1:
      case 2:
      case 3:
        return 'Clouds';
      case 45:
      case 48:
        return 'Fog';
      case 51:
      case 53:
      case 55:
      case 56:
      case 57:
        return 'Drizzle';
      case 61:
      case 63:
      case 65:
      case 66:
      case 67:
      case 80:
      case 81:
      case 82:
        return 'Rain';
      case 71:
      case 73:
      case 75:
      case 77:
      case 85:
      case 86:
        return 'Snow';
      case 95:
      case 96:
      case 99:
        return 'Thunderstorm';
      default:
        return 'Clear';
    }
  }
}

/// Mock weather service for testing and offline fallback.
class MockWeatherService implements WeatherService {
  @override
  Future<WeatherData> getCurrentWeather(double lat, double lon, {String? cityName}) async {
    final now = DateTime.now();
    return WeatherData(
      temperature: 24,
      feelsLike: 24,
      tempMin: 22,
      tempMax: 28,
      condition: 'Clouds',
      conditionIcon: 'clouds',
      humidity: 70,
      windSpeed: 12.0,
      pressure: 1012.0,
      sunrise: DateTime(now.year, now.month, now.day, 6, 15),
      sunset: DateTime(now.year, now.month, now.day, 18, 30),
      uvIndex: 4.2,
      cityName: cityName ?? 'Smart City',
      latitude: lat,
      longitude: lon,
      hourlyForecasts: List.generate(
        12,
        (i) => HourlyForecast(
          time: now.add(Duration(hours: i)),
          temperature: 22.0 + (i % 5),
          condition: 'Clouds',
        ),
      ),
      dailyForecasts: List.generate(
        5,
        (i) => DailyForecast(
          date: now.add(Duration(days: i)),
          tempMin: 20.0 + i,
          tempMax: 28.0 + i,
          condition: 'Clouds',
          uvIndexMax: 5.0,
          windSpeedMax: 15.0,
          precipitationProbability: (i * 15).clamp(0, 100),
        ),
      ),
    );
  }

  @override
  Future<List<CitySearchResult>> searchCities(String query) async {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return [];
    const cities = [
      CitySearchResult(
        name: 'London',
        region: 'England',
        country: 'United Kingdom',
        latitude: 51.5074,
        longitude: -0.1278,
      ),
      CitySearchResult(
        name: 'San Francisco',
        region: 'California',
        country: 'United States',
        latitude: 37.7749,
        longitude: -122.4194,
      ),
    ];
    return cities
        .where((c) => c.displayName.toLowerCase().contains(trimmed))
        .toList();
  }
}
