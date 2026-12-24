import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pro_compass/data/settings/settings_repository.dart';

void main() {
  group('SettingsRepository', () {
    test('Loads defaults and persists changes', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SettingsRepository();
      await repo.init();

      expect(repo.keepScreenOn, isFalse);
      expect(repo.enableVibration, isTrue);
      expect(repo.coordinateFormat, CoordinateFormat.dms);
      expect(repo.angleUnit, AngleUnit.degree);
      expect(repo.compassMode, CompassMode.standard);

      repo.enableVibration = false;
      repo.coordinateFormat = CoordinateFormat.dd;
      repo.angleUnit = AngleUnit.gradians;
      repo.compassMode = CompassMode.night;

      final reloaded = SettingsRepository();
      await reloaded.init();
      expect(reloaded.enableVibration, isFalse);
      expect(reloaded.coordinateFormat, CoordinateFormat.dd);
      expect(reloaded.angleUnit, AngleUnit.gradians);
      expect(reloaded.compassMode, CompassMode.night);
    });

    test('Clamps corrupted out-of-range enum indices safely', () async {
      SharedPreferences.setMockInitialValues({
        'coordinateFormat': 999,
        'angleUnit': -5,
        'compassMode': 42,
        'themeMode': -1,
      });
      final repo = SettingsRepository();
      await repo.init();

      expect(repo.coordinateFormat, CoordinateFormat.values.last);
      expect(repo.angleUnit, AngleUnit.values.first);
      expect(repo.compassMode, CompassMode.values.last);
      expect(repo.themeMode, AppThemeMode.values.first);
    });

    test('Angle formatting across all units', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SettingsRepository();
      await repo.init();

      repo.angleUnit = AngleUnit.degree;
      expect(repo.formatAngle(273.0), '273.0°');

      repo.angleUnit = AngleUnit.radians;
      expect(repo.formatAngle(273.0), '4.76 rad');

      repo.angleUnit = AngleUnit.milliRadians;
      expect(repo.formatAngle(273.0), '4765 mil');

      repo.angleUnit = AngleUnit.gradians;
      expect(repo.formatAngle(273.0), '303.3 gon');
    });

    test('Coordinate formatting and DMS/DDM carry rollover', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SettingsRepository();
      await repo.init();

      repo.coordinateFormat = CoordinateFormat.dms;
      expect(repo.formatCoordinates(31.999999, -74.999999), "32° 0' 0\" N, 75° 0' 0\" W");

      repo.coordinateFormat = CoordinateFormat.ddm;
      expect(repo.formatCoordinates(31.999999, -74.999999), "32° 0.000' N, 75° 0.000' W");

      repo.coordinateFormat = CoordinateFormat.dd;
      expect(repo.formatCoordinates(37.7749, -122.4194), '37.77490° N, 122.41940° W');

      repo.coordinateFormat = CoordinateFormat.utm;
      expect(repo.formatCoordinates(37.7749, -122.4194), isNotEmpty);

      repo.coordinateFormat = CoordinateFormat.mgrs;
      expect(repo.formatCoordinates(37.7749, -122.4194), isNotEmpty);
    });

    test('Keep Screen On invokes native wakelock channel on init and toggle', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final calls = <bool>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
        const MethodChannel('com.procompass.pro_compass/wakelock'),
        (call) async {
          if (call.method == 'setEnabled') {
            calls.add(call.arguments as bool);
          }
          return null;
        },
      );
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(
          const MethodChannel('com.procompass.pro_compass/wakelock'),
          null,
        );
      });

      SharedPreferences.setMockInitialValues({'keepScreenOn': true});
      final repo = SettingsRepository();
      await repo.init();
      expect(repo.keepScreenOn, isTrue);
      expect(calls, [true]);

      repo.keepScreenOn = false;
      expect(repo.keepScreenOn, isFalse);
      expect(calls, [true, false]);
    });
  });
}
