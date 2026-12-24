/// Data model for location information.
class LocationData {
  final double latitude;
  final double longitude;
  final double altitude; // meters
  final double speed; // m/s
  final double accuracy; // meters
  final String? address;
  final DateTime timestamp;

  const LocationData({
    required this.latitude,
    required this.longitude,
    this.altitude = 0,
    this.speed = 0,
    this.accuracy = 0,
    this.address,
    required this.timestamp,
  });

  static LocationData get empty => LocationData(
        latitude: 0,
        longitude: 0,
        timestamp: DateTime.now(),
      );

  bool get isEmpty => latitude == 0 && longitude == 0;

  /// Altitude in feet.
  double get altitudeFeet => altitude * 3.28084;

  /// Speed in km/h.
  double get speedKmh => speed * 3.6;

  /// Speed in mph.
  double get speedMph => speed * 2.23694;

  /// Format latitude in DMS (degrees, minutes, seconds).
  String get latDMS {
    final dir = latitude >= 0 ? 'N' : 'S';
    return '${_toDMS(latitude.abs())} $dir';
  }

  /// Format longitude in DMS.
  String get lonDMS {
    final dir = longitude >= 0 ? 'E' : 'W';
    return '${_toDMS(longitude.abs())} $dir';
  }

  String _toDMS(double decimal) {
    final safe = decimal.isFinite ? decimal.abs() : 0.0;
    var deg = safe.floor();
    final minFull = (safe - deg) * 60;
    var min = minFull.floor();
    var sec = ((minFull - min) * 60).round();
    if (sec >= 60) {
      sec = 0;
      min += 1;
    }
    if (min >= 60) {
      min = 0;
      deg += 1;
    }
    return "$deg° $min' $sec\"";
  }

  LocationData copyWith({
    double? latitude,
    double? longitude,
    double? altitude,
    double? speed,
    double? accuracy,
    String? address,
    DateTime? timestamp,
  }) {
    return LocationData(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      speed: speed ?? this.speed,
      accuracy: accuracy ?? this.accuracy,
      address: address ?? this.address,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
