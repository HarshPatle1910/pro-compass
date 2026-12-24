import 'package:flutter_test/flutter_test.dart';
import 'package:pro_compass/domain/model/compass_data.dart';
import 'package:pro_compass/domain/model/location_data.dart';

void main() {
  group('CompassData Cardinal Directions & Edge Cases', () {
    test('All 8 cardinal directions', () {
      expect(const CompassData(heading: 0, magneticFieldStrength: 45).cardinalDirection, 'N');
      expect(const CompassData(heading: 355, magneticFieldStrength: 45).cardinalDirection, 'N');
      expect(const CompassData(heading: 45, magneticFieldStrength: 45).cardinalDirection, 'NE');
      expect(const CompassData(heading: 90, magneticFieldStrength: 45).cardinalDirection, 'E');
      expect(const CompassData(heading: 135, magneticFieldStrength: 45).cardinalDirection, 'SE');
      expect(const CompassData(heading: 180, magneticFieldStrength: 45).cardinalDirection, 'S');
      expect(const CompassData(heading: 225, magneticFieldStrength: 45).cardinalDirection, 'SW');
      expect(const CompassData(heading: 270, magneticFieldStrength: 45).cardinalDirection, 'W');
      expect(const CompassData(heading: 315, magneticFieldStrength: 45).cardinalDirection, 'NW');
    });

    test('trueHeading overrides magnetic heading', () {
      const data = CompassData(
        heading: 0,
        trueHeading: 90,
        magneticFieldStrength: 45,
      );
      expect(data.cardinalDirection, 'E');
      expect(data.headingDegrees, 90);
    });

    test('Wrap-around rounding and non-finite guards', () {
      expect(
        const CompassData(heading: 359.7, magneticFieldStrength: 45).headingDegrees,
        0,
      );
      expect(
        const CompassData(heading: -10, magneticFieldStrength: 45).cardinalDirection,
        'N',
      );
      expect(
        const CompassData(heading: double.nan, magneticFieldStrength: 0).cardinalDirection,
        'N',
      );
      expect(
        const CompassData(heading: double.infinity, magneticFieldStrength: 0).headingDegrees,
        0,
      );
    });
  });

  group('LocationData Conversions & DMS Rollover', () {
    test('Unit conversions are accurate', () {
      final loc = LocationData(
        latitude: 37.7749,
        longitude: -122.4194,
        altitude: 100,
        speed: 10,
        timestamp: DateTime(2026),
      );
      expect(loc.altitudeFeet, closeTo(328.084, 0.01));
      expect(loc.speedKmh, closeTo(36.0, 0.01));
      expect(loc.speedMph, closeTo(22.3694, 0.01));
      expect(loc.latDMS.endsWith('N'), isTrue);
      expect(loc.lonDMS.endsWith('W'), isTrue);
    });

    test('DMS handles 60-second and 60-minute carry rollover', () {
      final loc = LocationData(
        latitude: 31.999999,
        longitude: -74.999999,
        timestamp: DateTime(2026),
      );
      expect(loc.latDMS, "32° 0' 0\" N");
      expect(loc.lonDMS, "75° 0' 0\" W");
    });

    test('DMS handles non-finite values safely', () {
      final loc = LocationData(
        latitude: double.nan,
        longitude: double.infinity,
        timestamp: DateTime(2026),
      );
      expect(loc.latDMS, "0° 0' 0\" S");
      expect(loc.lonDMS, "0° 0' 0\" E");
    });
  });
}
