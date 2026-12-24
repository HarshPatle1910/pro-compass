/// Accuracy level of the compass sensor.
enum SensorAccuracy {
  /// Sensor data is unreliable.
  unreliable,

  /// Low accuracy – calibration recommended.
  low,

  /// Medium accuracy – usable.
  medium,

  /// High accuracy – excellent.
  high,
}

/// Immutable data class representing the current compass reading.
class CompassData {
  /// Magnetic heading in degrees [0, 360).
  final double heading;

  /// True heading in degrees [0, 360), if declination is known.
  final double? trueHeading;

  /// Magnetic field strength in microtesla (μT).
  final double magneticFieldStrength;

  /// Magnetic declination in degrees.
  final double? declination;

  /// Device pitch in degrees.
  final double pitch;

  /// Device roll in degrees.
  final double roll;

  /// Current sensor accuracy.
  final SensorAccuracy accuracy;

  const CompassData({
    required this.heading,
    this.trueHeading,
    required this.magneticFieldStrength,
    this.declination,
    this.pitch = 0,
    this.roll = 0,
    this.accuracy = SensorAccuracy.high,
  });

  /// Default / zero state.
  static const CompassData zero = CompassData(
    heading: 0,
    magneticFieldStrength: 0,
    accuracy: SensorAccuracy.unreliable,
  );

  /// Returns the cardinal direction string for the current heading.
  String get cardinalDirection {
    final raw = trueHeading ?? heading;
    final h = raw.isFinite ? (raw % 360) : 0.0;
    if (h >= 337.5 || h < 22.5) return 'N';
    if (h < 67.5) return 'NE';
    if (h < 112.5) return 'E';
    if (h < 157.5) return 'SE';
    if (h < 202.5) return 'S';
    if (h < 247.5) return 'SW';
    if (h < 292.5) return 'W';
    return 'NW';
  }

  /// Returns heading as integer degrees.
  int get headingDegrees {
    final raw = trueHeading ?? heading;
    if (!raw.isFinite) return 0;
    return ((raw % 360).round()) % 360;
  }

  CompassData copyWith({
    double? heading,
    double? trueHeading,
    double? magneticFieldStrength,
    double? declination,
    double? pitch,
    double? roll,
    SensorAccuracy? accuracy,
  }) {
    return CompassData(
      heading: heading ?? this.heading,
      trueHeading: trueHeading ?? this.trueHeading,
      magneticFieldStrength:
          magneticFieldStrength ?? this.magneticFieldStrength,
      declination: declination ?? this.declination,
      pitch: pitch ?? this.pitch,
      roll: roll ?? this.roll,
      accuracy: accuracy ?? this.accuracy,
    );
  }
}
