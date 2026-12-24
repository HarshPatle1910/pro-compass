import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../data/weather/weather_service.dart';
import '../../domain/model/weather_data.dart';

/// ViewModel for managing real-time weather data and city selection.
class WeatherViewModel extends ChangeNotifier {
  final WeatherService _service;
  Timer? _refreshTimer;

  WeatherData? _weather;
  bool _isLoading = false;
  String? _error;
  bool _isUsingLiveLocation = true;
  String _selectedCityName = 'Current Location';
  double? _customLat;
  double? _customLon;
  bool _disposed = false;

  WeatherViewModel({WeatherService? service})
      : _service = service ?? RealWeatherService() {
    // Periodically update live weather every 10 minutes
    _refreshTimer = Timer.periodic(const Duration(minutes: 10), (_) {
      refreshWeather();
    });
  }

  WeatherData? get weather => _weather;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isUsingLiveLocation => _isUsingLiveLocation;
  String get selectedCityName => _selectedCityName;

  /// Load weather using device's current location or custom location.
  Future<void> loadWeather({bool forceRefresh = false}) async {
    if (_disposed) return;
    if (_isLoading && !forceRefresh) return;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      if (_isUsingLiveLocation) {
        await _loadWeatherForCurrentLocation();
      } else if (_customLat != null && _customLon != null) {
        _weather = await _service.getCurrentWeather(
          _customLat!,
          _customLon!,
          cityName: _selectedCityName,
        );
      } else {
        await _loadWeatherForCurrentLocation();
      }
      _error = null;
    } catch (_) {
      _error = 'Unable to update weather data. Check your network connection.';
    } finally {
      _isLoading = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  Future<void> _loadWeatherForCurrentLocation() async {
    double lat = 17.3924;
    double lon = 78.3400;

    try {
      LocationPermission permission = await Geolocator.checkPermission()
          .timeout(const Duration(seconds: 3));
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission()
            .timeout(const Duration(seconds: 8));
      }
      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        final serviceEnabled = await Geolocator.isLocationServiceEnabled()
            .timeout(const Duration(seconds: 3));
        if (serviceEnabled) {
          try {
            final pos = await Geolocator.getCurrentPosition(
              locationSettings: const LocationSettings(
                accuracy: LocationAccuracy.medium,
                timeLimit: Duration(seconds: 8),
              ),
            );
            lat = pos.latitude;
            lon = pos.longitude;
          } catch (_) {
            final lastKnown = await Geolocator.getLastKnownPosition()
                .timeout(const Duration(seconds: 3));
            if (lastKnown != null) {
              lat = lastKnown.latitude;
              lon = lastKnown.longitude;
            }
          }
        }
      }
    } catch (_) {
      // Fall back to default coordinates when location services are unavailable.
    }

    _weather = await _service.getCurrentWeather(lat, lon);
  }

  /// Manually select a city.
  Future<void> selectCity(CitySearchResult city) async {
    _isUsingLiveLocation = false;
    _selectedCityName = city.displayName;
    _customLat = city.latitude;
    _customLon = city.longitude;
    await loadWeather(forceRefresh: true);
  }

  /// Switch back to live GPS location.
  Future<void> useLiveLocation() async {
    _isUsingLiveLocation = true;
    _selectedCityName = 'Current Location';
    _customLat = null;
    _customLon = null;
    await loadWeather(forceRefresh: true);
  }

  /// Search cities via service. Errors are propagated so callers can display them.
  Future<List<CitySearchResult>> searchCities(String query) {
    return _service.searchCities(query);
  }

  /// Force refresh data.
  Future<void> refreshWeather() async {
    await loadWeather(forceRefresh: true);
  }

  @override
  void dispose() {
    _disposed = true;
    _refreshTimer?.cancel();
    super.dispose();
  }
}
