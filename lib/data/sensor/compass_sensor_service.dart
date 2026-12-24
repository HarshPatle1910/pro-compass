import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../../domain/model/compass_data.dart';

/// Service providing real-time compass data from device sensors.
///
/// Prefers RotationVector (via flutter_compass) for heading.
/// Reads magnetometer for field strength and accelerometer for pitch/roll.
/// Applies low-pass filtering for smooth compass rotation and handles
/// missing/erroring sensors safely.
class CompassSensorService {
  StreamSubscription<CompassEvent>? _compassSub;
  StreamSubscription<MagnetometerEvent>? _magSub;
  StreamSubscription<AccelerometerEvent>? _accelSub;

  final _controller = StreamController<CompassData>.broadcast();

  /// Smooth compass data stream.
  Stream<CompassData> get compassStream => _controller.stream;

  // Low-pass filter state
  double _smoothedHeading = 0;
  double _magneticStrength = 0;
  SensorAccuracy _accuracy = SensorAccuracy.high;

  // Accelerometer values for pitch/roll
  double _pitch = 0;
  double _roll = 0;

  // Low-pass filter coefficient (0–1). Higher = smoother, slower.
  static const double _alpha = 0.15;

  bool _isStarted = false;
  bool _hasReceivedHeading = false;

  /// Start listening to sensors.
  void start() {
    if (_isStarted) return;
    _isStarted = true;

    // Primary heading from flutter_compass (uses RotationVector when available)
    try {
      _compassSub = FlutterCompass.events?.listen(
        (event) {
          final raw = event.heading;
          if (raw == null || !raw.isFinite) return;

          if (!_hasReceivedHeading) {
            _smoothedHeading = raw;
            _hasReceivedHeading = true;
          } else {
            _smoothedHeading = _lowPassAngle(_smoothedHeading, raw, _alpha);
          }

          // Accuracy from flutter_compass
          if (event.accuracy != null && event.accuracy!.isFinite) {
            if (event.accuracy! < 15) {
              _accuracy = SensorAccuracy.high;
            } else if (event.accuracy! < 30) {
              _accuracy = SensorAccuracy.medium;
            } else if (event.accuracy! < 45) {
              _accuracy = SensorAccuracy.low;
            } else {
              _accuracy = SensorAccuracy.unreliable;
            }
          }

          _emit();
        },
        onError: (Object error) {
          debugPrint('Compass stream error: $error');
          _accuracy = SensorAccuracy.unreliable;
          _emit();
        },
      );
    } catch (e) {
      debugPrint('Compass sensor unavailable: $e');
      _accuracy = SensorAccuracy.unreliable;
      _emit();
    }

    // Magnetometer for field strength
    try {
      _magSub = magnetometerEventStream().listen(
        (event) {
          final strength = math.sqrt(
            event.x * event.x + event.y * event.y + event.z * event.z,
          );
          if (strength.isFinite) {
            _magneticStrength = strength;
          }
        },
        onError: (Object error) {
          debugPrint('Magnetometer stream error: $error');
        },
      );
    } catch (e) {
      debugPrint('Magnetometer unavailable: $e');
    }

    // Accelerometer for pitch/roll
    try {
      _accelSub = accelerometerEventStream().listen(
        (event) {
          // Pitch: rotation around X axis
          final pitch = math.atan2(event.y, event.z) * (180 / math.pi);
          // Roll: rotation around Y axis
          final roll = math.atan2(
                -event.x,
                math.sqrt(event.y * event.y + event.z * event.z),
              ) *
              (180 / math.pi);
          if (pitch.isFinite) _pitch = pitch;
          if (roll.isFinite) _roll = roll;
        },
        onError: (Object error) {
          debugPrint('Accelerometer stream error: $error');
        },
      );
    } catch (e) {
      debugPrint('Accelerometer unavailable: $e');
    }
  }

  /// Stop listening to sensors.
  void stop() {
    _isStarted = false;
    _hasReceivedHeading = false;
    _compassSub?.cancel();
    _magSub?.cancel();
    _accelSub?.cancel();
    _compassSub = null;
    _magSub = null;
    _accelSub = null;
  }

  void _emit() {
    if (_controller.isClosed) return;
    _controller.add(CompassData(
      heading: _normalizeAngle(_smoothedHeading),
      magneticFieldStrength: _magneticStrength,
      accuracy: _accuracy,
      pitch: _pitch,
      roll: _roll,
    ));
  }

  /// Low-pass filter for angles (handles 0°/360° wrap-around).
  double _lowPassAngle(double previous, double current, double alpha) {
    double diff = current - previous;
    // Handle wrap-around
    if (diff > 180) diff -= 360;
    if (diff < -180) diff += 360;
    return previous + alpha * diff;
  }

  double _normalizeAngle(double angle) {
    if (!angle.isFinite) return 0;
    angle = angle % 360;
    if (angle < 0) angle += 360;
    return angle;
  }

  /// Dispose resources.
  void dispose() {
    stop();
    _controller.close();
  }
}
