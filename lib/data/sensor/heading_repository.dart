import 'dart:async';
import '../../domain/model/compass_data.dart';
import 'compass_sensor_service.dart';

/// Repository that manages the compass sensor lifecycle and exposes
/// a stream of [CompassData] to consumers (ViewModels).
class HeadingRepository {
  final CompassSensorService _sensorService;

  HeadingRepository({CompassSensorService? sensorService})
      : _sensorService = sensorService ?? CompassSensorService();

  /// Stream of compass data updates.
  Stream<CompassData> get compassDataStream => _sensorService.compassStream;

  /// Start sensor listeners.
  void startListening() => _sensorService.start();

  /// Stop sensor listeners (e.g., when app goes to background).
  void stopListening() => _sensorService.stop();

  /// Dispose all resources.
  void dispose() => _sensorService.dispose();
}
