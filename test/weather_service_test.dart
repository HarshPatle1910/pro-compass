import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pro_compass/data/weather/weather_service.dart';
import 'package:pro_compass/domain/model/weather_data.dart';
import 'package:pro_compass/ui/weather/weather_view_model.dart';

class _FailingWeatherService implements WeatherService {
  @override
  Future<WeatherData> getCurrentWeather(double lat, double lon,
      {String? cityName}) async {
    throw Exception('network down');
  }

  @override
  Future<List<CitySearchResult>> searchCities(String query) async {
    throw Exception('search down');
  }
}

void main() {
  group('RealWeatherService', () {
    test('Parses weather including precipitation_probability_max', () async {
      final now = DateTime.now();
      final today =
          '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

      final client = MockClient((request) async {
        expect(
          request.url.queryParameters['daily'],
          contains('precipitation_probability_max'),
        );
        return http.Response(
          json.encode({
            'current': {
              'temperature_2m': 25.5,
              'relative_humidity_2m': 60,
              'apparent_temperature': 26.0,
              'weather_code': 0,
              'surface_pressure': 1015.0,
              'wind_speed_10m': 11.2,
            },
            'hourly': {
              'time': [now.add(const Duration(hours: 1)).toIso8601String()],
              'temperature_2m': [24.0],
              'relative_humidity_2m': [62],
              'weather_code': [2],
              'wind_speed_10m': [10.0],
            },
            'daily': {
              'time': [today],
              'weather_code': [61],
              'temperature_2m_max': [29.0],
              'temperature_2m_min': [18.0],
              'sunrise': ['${today}T06:00'],
              'sunset': ['${today}T18:30'],
              'uv_index_max': [6.5],
              'wind_speed_10m_max': [18.0],
              'precipitation_probability_max': [75],
            },
          }),
          200,
        );
      });

      final service = RealWeatherService(client: client);
      final data = await service.getCurrentWeather(
        37.77,
        -122.41,
        cityName: 'San Francisco',
      );
      expect(data.cityName, 'San Francisco');
      expect(data.temperature, 25.5);
      expect(data.dailyForecasts, hasLength(1));
      expect(data.dailyForecasts.first.condition, 'Rain');
      expect(data.dailyForecasts.first.precipitationProbability, 75);
    });

    test('Throws on HTTP error or invalid JSON format', () async {
      final errService = RealWeatherService(
        client: MockClient((_) async => http.Response('err', 500)),
      );
      await expectLater(
        errService.getCurrentWeather(0, 0, cityName: 'Test'),
        throwsException,
      );

      final badJsonService = RealWeatherService(
        client: MockClient((_) async => http.Response('[]', 200)),
      );
      await expectLater(
        badJsonService.getCurrentWeather(0, 0, cityName: 'Test'),
        throwsA(isA<FormatException>()),
      );
    });

    test('searchCities parses valid entries, skips malformed, throws on 500', () async {
      final client = MockClient((_) async {
        return http.Response(
          json.encode({
            'results': [
              {
                'name': 'London',
                'admin1': 'England',
                'country': 'United Kingdom',
                'latitude': 51.5074,
                'longitude': -0.1278,
              },
              {
                'name': 'BrokenEntry',
                'latitude': 'not-a-number',
                'longitude': 0,
              },
              {
                'name': '',
                'latitude': 10.0,
                'longitude': 20.0,
              },
            ],
          }),
          200,
        );
      });

      final service = RealWeatherService(client: client);
      expect(await service.searchCities('   '), isEmpty);

      final results = await service.searchCities('London');
      expect(results, hasLength(1));
      expect(results.first.name, 'London');

      final failService = RealWeatherService(
        client: MockClient((_) async => http.Response('fail', 500)),
      );
      await expectLater(failService.searchCities('London'), throwsException);
    });
  });

  group('WeatherViewModel', () {
    test('Handles selectCity, live location, and network failures gracefully', () async {
      final vm = WeatherViewModel(service: MockWeatherService());
      addTearDown(vm.dispose);

      await vm.selectCity(const CitySearchResult(
        name: 'London',
        region: 'England',
        country: 'United Kingdom',
        latitude: 51.5074,
        longitude: -0.1278,
      ));
      expect(vm.isUsingLiveLocation, isFalse);
      expect(vm.weather?.cityName, 'London, England, United Kingdom');
      expect(vm.error, isNull);

      final failVm = WeatherViewModel(service: _FailingWeatherService());
      addTearDown(failVm.dispose);
      await failVm.selectCity(const CitySearchResult(
        name: 'Paris',
        region: '',
        country: 'France',
        latitude: 48.85,
        longitude: 2.35,
      ));
      expect(failVm.isLoading, isFalse);
      expect(failVm.error, isNotNull);
      await expectLater(failVm.searchCities('Paris'), throwsException);
    });
  });
}
