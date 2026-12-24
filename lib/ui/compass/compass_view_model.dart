import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/sensor/heading_repository.dart';
import '../../data/settings/settings_repository.dart';
import '../../domain/model/compass_data.dart';

/// ViewModel for the Compass screen.
/// Manages heading state, selected mode, and calibration alerts.
class CompassViewModel extends ChangeNotifier {
  final HeadingRepository _headingRepo;
  final SettingsRepository _settings;

  StreamSubscription<CompassData>? _sub;

  CompassData _compassData = CompassData.zero;
  bool _showCalibrationBanner = false;
  bool _isListening = false;
  bool _disposed = false;

  CompassViewModel({
    required HeadingRepository headingRepository,
    required SettingsRepository settings,
  })  : _headingRepo = headingRepository,
        _settings = settings;

  CompassData get compassData => _compassData;
  bool get showCalibrationBanner => _showCalibrationBanner;
  bool get isListening => _isListening;

  CompassMode get selectedMode => _settings.compassMode;
  set selectedMode(CompassMode mode) {
    _settings.compassMode = mode;
    if (!_disposed) notifyListeners();
  }

  /// Start receiving compass data.
  void startListening() {
    if (_isListening || _disposed) return;
    _isListening = true;
    _headingRepo.startListening();
    _sub = _headingRepo.compassDataStream.listen(
      (data) {
        if (_disposed) return;
        _compassData = data;
        _showCalibrationBanner = data.accuracy == SensorAccuracy.low ||
            data.accuracy == SensorAccuracy.unreliable;
        notifyListeners();
      },
      onError: (_) {
        if (_disposed) return;
        _compassData = _compassData.copyWith(accuracy: SensorAccuracy.unreliable);
        _showCalibrationBanner = true;
        notifyListeners();
      },
    );
  }

  /// Stop receiving compass data (e.g., when screen is not visible).
  void stopListening() {
    _isListening = false;
    _sub?.cancel();
    _sub = null;
    _headingRepo.stopListening();
  }

  /// Dismiss the calibration banner.
  void dismissCalibrationBanner() {
    _showCalibrationBanner = false;
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    stopListening();
    _headingRepo.dispose();
    super.dispose();
  }
}
