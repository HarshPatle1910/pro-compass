import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../../components/app_top_bar.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Sensor status screen – probes real device sensors via sensors_plus and flutter_compass.
class SensorScreen extends StatefulWidget {
  const SensorScreen({super.key});

  @override
  State<SensorScreen> createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  final List<StreamSubscription<dynamic>> _subs = [];
  Timer? _timeoutTimer;
  late List<_SensorInfo> _sensors;

  @override
  void initState() {
    super.initState();
    _probeSensors();
  }

  @override
  void dispose() {
    _cancelSubscriptions();
    super.dispose();
  }

  void _cancelSubscriptions() {
    _timeoutTimer?.cancel();
    _timeoutTimer = null;
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
  }

  void _probeSensors() {
    _cancelSubscriptions();

    _sensors = [
      _SensorInfo(
        id: 'compass',
        name: 'Compass / Heading Sensor',
        description: 'Provides magnetic north azimuth for compass modes',
        status: _SensorStatus.checking,
      ),
      _SensorInfo(
        id: 'magnetometer',
        name: 'Magnetometer',
        description: 'Measures ambient magnetic field strength (μT)',
        status: _SensorStatus.checking,
      ),
      _SensorInfo(
        id: 'accelerometer',
        name: 'Accelerometer',
        description: 'Measures tilt, pitch, and roll for the spirit level',
        status: _SensorStatus.checking,
      ),
      _SensorInfo(
        id: 'gyroscope',
        name: 'Gyroscope',
        description: 'Measures device angular rotation rate',
        status: _SensorStatus.checking,
      ),
      _SensorInfo(
        id: 'user_accel',
        name: 'Linear Acceleration Sensor',
        description: 'Measures device motion excluding gravity',
        status: _SensorStatus.checking,
      ),
    ];

    if (mounted) setState(() {});

    // 1. Compass / heading sensor
    try {
      final stream = FlutterCompass.events;
      if (stream == null) {
        _updateSensor('compass', _SensorStatus.unavailable, 'Not supported');
      } else {
        _subs.add(
          stream.listen(
            (event) {
              final h = event.heading;
              final reading = (h != null && h.isFinite)
                  ? '${((h % 360) + 360) % 360 == 360 ? 0 : (((h % 360) + 360) % 360).toStringAsFixed(1)}°'
                  : 'Waiting for calibration';
              _updateSensor('compass', _SensorStatus.active, reading);
            },
            onError: (_) =>
                _updateSensor('compass', _SensorStatus.error, 'Stream error'),
          ),
        );
      }
    } catch (_) {
      _updateSensor('compass', _SensorStatus.unavailable, 'Unavailable');
    }

    // 2. Magnetometer
    try {
      _subs.add(
        magnetometerEventStream().listen(
          (e) {
            final mag = _vectorMag(e.x, e.y, e.z);
            _updateSensor(
              'magnetometer',
              _SensorStatus.active,
              '${mag.toStringAsFixed(1)} μT',
            );
          },
          onError: (_) => _updateSensor(
              'magnetometer', _SensorStatus.unavailable, 'Unavailable'),
        ),
      );
    } catch (_) {
      _updateSensor('magnetometer', _SensorStatus.unavailable, 'Unavailable');
    }

    // 3. Accelerometer
    try {
      _subs.add(
        accelerometerEventStream().listen(
          (e) {
            _updateSensor(
              'accelerometer',
              _SensorStatus.active,
              'X:${e.x.toStringAsFixed(1)} Y:${e.y.toStringAsFixed(1)} Z:${e.z.toStringAsFixed(1)} m/s²',
            );
          },
          onError: (_) => _updateSensor(
              'accelerometer', _SensorStatus.unavailable, 'Unavailable'),
        ),
      );
    } catch (_) {
      _updateSensor('accelerometer', _SensorStatus.unavailable, 'Unavailable');
    }

    // 4. Gyroscope
    try {
      _subs.add(
        gyroscopeEventStream().listen(
          (e) {
            _updateSensor(
              'gyroscope',
              _SensorStatus.active,
              'X:${e.x.toStringAsFixed(2)} Y:${e.y.toStringAsFixed(2)} Z:${e.z.toStringAsFixed(2)} rad/s',
            );
          },
          onError: (_) => _updateSensor(
              'gyroscope', _SensorStatus.unavailable, 'Unavailable'),
        ),
      );
    } catch (_) {
      _updateSensor('gyroscope', _SensorStatus.unavailable, 'Unavailable');
    }

    // 5. User Accelerometer (Linear Acceleration)
    try {
      _subs.add(
        userAccelerometerEventStream().listen(
          (e) {
            _updateSensor(
              'user_accel',
              _SensorStatus.active,
              'X:${e.x.toStringAsFixed(1)} Y:${e.y.toStringAsFixed(1)} Z:${e.z.toStringAsFixed(1)} m/s²',
            );
          },
          onError: (_) => _updateSensor(
              'user_accel', _SensorStatus.unavailable, 'Unavailable'),
        ),
      );
    } catch (_) {
      _updateSensor('user_accel', _SensorStatus.unavailable, 'Unavailable');
    }

    // Mark any sensor that still hasn't emitted after 2 seconds as No Signal
    _timeoutTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      var changed = false;
      for (final s in _sensors) {
        if (s.status == _SensorStatus.checking) {
          s.status = _SensorStatus.noSignal;
          s.reading = 'No signal detected';
          changed = true;
        }
      }
      if (changed) setState(() {});
    });
  }

  double _vectorMag(double x, double y, double z) {
    final sq = x * x + y * y + z * z;
    if (!sq.isFinite || sq <= 0) return 0;
    return math.sqrt(sq);
  }

  void _updateSensor(String id, _SensorStatus status, String reading) {
    if (!mounted) return;
    final idx = _sensors.indexWhere((s) => s.id == id);
    if (idx == -1) return;
    final sensor = _sensors[idx];
    if (sensor.status == status && sensor.reading == reading) return;
    setState(() {
      sensor.status = status;
      sensor.reading = reading;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activeCount =
        _sensors.where((s) => s.status == _SensorStatus.active).length;

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppTopBar(
        title: l10n?.titleSensorStatus ?? 'Sensor Status',
        showBackButton: true,
        onMenuPressed: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          // Summary banner
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.darkNavyCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                const Icon(Icons.sensors,
                    color: AppColors.cyanAccent, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n?.sensorsActiveSummary(activeCount, _sensors.length) ??
                        '$activeCount of ${_sensors.length} sensors active',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: _probeSensors,
                  icon: const Icon(Icons.refresh,
                      size: 16, color: AppColors.cyanAccent),
                  label: Text(
                    l10n?.refresh ?? 'Refresh',
                    style: const TextStyle(
                        color: AppColors.cyanAccent, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _sensors.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) =>
                  _sensorCard(_sensors[index], l10n),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sensorCard(_SensorInfo sensor, AppLocalizations? l10n) {
    final (label, color) = switch (sensor.status) {
      _SensorStatus.active => (
          l10n?.statusActive ?? 'Active',
          AppColors.sensorExcellent
        ),
      _SensorStatus.checking => (
          l10n?.statusChecking ?? 'Checking…',
          AppColors.warningAmber
        ),
      _SensorStatus.noSignal => (
          l10n?.statusNoSignal ?? 'No Signal',
          AppColors.warningAmber
        ),
      _SensorStatus.unavailable => (
          l10n?.statusUnavailable ?? 'Unavailable',
          AppColors.sensorUnavailable
        ),
      _SensorStatus.error => (
          l10n?.statusError ?? 'Error',
          AppColors.sensorError
        ),
    };

    final (localizedName, localizedDesc) = switch (sensor.id) {
      'compass' => (
          l10n?.sensorCompassName ?? sensor.name,
          l10n?.sensorCompassDesc ?? sensor.description
        ),
      'magnetometer' => (
          l10n?.sensorMagName ?? sensor.name,
          l10n?.sensorMagDesc ?? sensor.description
        ),
      'accelerometer' => (
          l10n?.sensorAccelName ?? sensor.name,
          l10n?.sensorAccelDesc ?? sensor.description
        ),
      'gyroscope' => (
          l10n?.sensorGyroName ?? sensor.name,
          l10n?.sensorGyroDesc ?? sensor.description
        ),
      _ => (
          l10n?.sensorLinearAccelName ?? sensor.name,
          l10n?.sensorLinearAccelDesc ?? sensor.description
        ),
    };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider, width: 0.6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizedName,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  localizedDesc,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                if (sensor.reading.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    sensor.reading,
                    style: const TextStyle(
                      color: AppColors.cyanAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withValues(alpha: 0.45)),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _SensorStatus { checking, active, noSignal, unavailable, error }

class _SensorInfo {
  final String id;
  final String name;
  final String description;
  _SensorStatus status;
  String reading;

  _SensorInfo({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
  }) : reading = '';
}
