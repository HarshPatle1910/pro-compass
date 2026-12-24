import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import '../../components/mode_selector.dart';
import '../../components/metric_row.dart';
import '../../data/settings/settings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import 'compass_view_model.dart';
import 'widgets/standard_compass.dart';
import 'widgets/digital_compass.dart';
import 'widgets/telescope_compass.dart';
import 'widgets/night_compass.dart';
import 'widgets/satellite_compass.dart';
import 'widgets/camera_compass.dart';
import 'widgets/map_compass.dart';
import 'widgets/device_orientation_indicator.dart';

/// Main compass screen assembling the top bar, mode selector,
/// metric row, compass visualization, FAB, and footer.
class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  State<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen>
    with WidgetsBindingObserver {
  Position? _currentPosition;
  String? _locationName;
  StreamSubscription<Position>? _positionSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CompassViewModel>().startListening();
      _initLocation();
    });
  }

  Future<void> _initLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        if (mounted) {
          setState(() => _locationName =
              AppLocalizations.of(context)?.locationPermissionDenied ??
                  'Location permission denied');
        }
        return;
      }

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          setState(() => _locationName =
              AppLocalizations.of(context)?.locationServicesDisabled ??
                  'Location services disabled');
        }
        return;
      }

      try {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.medium,
            timeLimit: Duration(seconds: 5),
          ),
        );
        if (mounted) {
          setState(() => _currentPosition = pos);
          _resolvePlaceName(pos.latitude, pos.longitude);
        }
      } catch (_) {}

      await _positionSub?.cancel();
      _positionSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          distanceFilter: 10,
        ),
      ).listen(
        (pos) {
          if (!mounted) return;
          setState(() => _currentPosition = pos);
          _resolvePlaceName(pos.latitude, pos.longitude);
        },
        onError: (_) {
          if (mounted && _currentPosition == null) {
            setState(() => _locationName =
                AppLocalizations.of(context)?.locationUnavailable ??
                    'Location unavailable');
          }
        },
      );
    } catch (_) {
      if (mounted && _currentPosition == null) {
        setState(() => _locationName =
            AppLocalizations.of(context)?.locationUnavailable ??
                'Location unavailable');
      }
    }
  }

  Future<void> _resolvePlaceName(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty && mounted) {
        final p = placemarks.first;
        final locality = p.locality ?? p.subAdministrativeArea ?? '';
        final state = p.administrativeArea ?? '';
        final country = p.country ?? '';
        final parts = [locality, state, country].where((s) => s.isNotEmpty).toList();
        setState(() => _locationName = parts.isNotEmpty ? parts.join(', ') : '$lat, $lng');
      }
    } catch (_) {
      if (mounted) {
        setState(() => _locationName = 'Lat: ${lat.toStringAsFixed(2)}, Lon: ${lng.toStringAsFixed(2)}');
      }
    }
  }

  @override
  void dispose() {
    _positionSub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final vm = context.read<CompassViewModel>();
    if (state == AppLifecycleState.resumed) {
      vm.startListening();
    } else if (state == AppLifecycleState.paused) {
      vm.stopListening();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CompassViewModel, SettingsRepository>(
      builder: (context, vm, settings, _) {
        final l10n = AppLocalizations.of(context);
        final data = vm.compassData;
        final mode = vm.selectedMode;

        return Column(
          children: [
            // Mode selector
            ModeSelector(
              selectedMode: mode,
              onModeChanged: (m) => vm.selectedMode = m,
            ),

            // Metric row
            MetricRow(
              strengthMicroTesla: data.magneticFieldStrength,
              accuracy: data.accuracy,
            ),

            // Calibration banner
            if (vm.showCalibrationBanner)
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: AppColors.needleRed.withValues(alpha: 0.15),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded,
                        color: AppColors.needleRed, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n?.calibrationBanner ??
                            'Low accuracy — move device in a figure-8 to calibrate.',
                        style: TextStyle(
                          color: AppColors.needleRed.withValues(alpha: 0.9),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: vm.dismissCalibrationBanner,
                      child: const Icon(Icons.close,
                          color: AppColors.needleRed, size: 16),
                    ),
                  ],
                ),
              ),

            // Compass visualization
            Expanded(
              child: Stack(
                children: [
                  _buildCompassWidget(mode, data.heading),

                  // Device orientation guidance overlay
                  DeviceOrientationIndicator(
                    pitch: data.pitch,
                    roll: data.roll,
                  ),

                  // Location FAB for non-map modes
                  if (mode != CompassMode.map && mode != CompassMode.satellite)
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: FloatingActionButton(
                        heroTag: 'compass_location_fab',
                        backgroundColor: AppColors.fabBlue,
                        elevation: 6,
                        onPressed: () async {
                          if (settings.enableVibration) {
                            HapticFeedback.mediumImpact();
                          }
                          try {
                            final permission = await Geolocator.checkPermission();
                            if (permission != LocationPermission.whileInUse &&
                                permission != LocationPermission.always) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      l10n?.enableLocationToRefresh ??
                                          'Enable location permission to refresh GPS coordinates.',
                                    ),
                                    duration: const Duration(seconds: 3),
                                    backgroundColor: AppColors.darkNavyCard,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                );
                              }
                              return;
                            }
                            final pos = await Geolocator.getCurrentPosition(
                              locationSettings: const LocationSettings(
                                accuracy: LocationAccuracy.high,
                                timeLimit: Duration(seconds: 5),
                              ),
                            );
                            if (context.mounted) {
                              setState(() => _currentPosition = pos);
                              _resolvePlaceName(pos.latitude, pos.longitude);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Location: ${settings.formatCoordinates(pos.latitude, pos.longitude)} (±${pos.accuracy.round()}m)',
                                  ),
                                  duration: const Duration(seconds: 3),
                                  backgroundColor: AppColors.darkNavyCard,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            }
                          } catch (_) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n?.acquiringGpsFix ??
                                        'Acquiring GPS location fix…',
                                  ),
                                  duration: const Duration(seconds: 2),
                                  backgroundColor: AppColors.darkNavyCard,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        child: const Icon(
                          Icons.my_location,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Footer: heading + coordinates (reactive to SettingsRepository)
            _buildFooter(data, settings),
          ],
        );
      },
    );
  }

  Widget _buildCompassWidget(CompassMode mode, double heading) {
    switch (mode) {
      case CompassMode.standard:
        return StandardCompass(heading: heading);
      case CompassMode.digital:
        return DigitalCompass(heading: heading);
      case CompassMode.telescope:
        return TelescopeCompass(heading: heading);
      case CompassMode.night:
        return NightCompass(heading: heading);
      case CompassMode.satellite:
        return SatelliteCompass(heading: heading);
      case CompassMode.camera:
        return CameraCompass(heading: heading);
      case CompassMode.map:
        return MapCompass(heading: heading);
    }
  }

  Widget _buildFooter(dynamic data, SettingsRepository settings) {
    final l10n = AppLocalizations.of(context);
    final pos = _currentPosition;
    final coordsText = pos != null
        ? settings.formatCoordinates(pos.latitude, pos.longitude)
        : (l10n?.waitingForGps ?? 'Waiting for GPS…');
    final displayLocation = _locationName ?? (l10n?.locating ?? 'Locating…');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 8, top: 8, left: 16, right: 16),
      color: _getFooterBgColor(),
      child: Column(
        children: [
          // Heading: converted to user's selected AngleUnit
          FittedBox(
            fit: BoxFit.scaleDown,
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: settings.formatAngleValue(
                      data.heading,
                      precision: settings.angleUnit == AngleUnit.degree ? 0 : 2,
                    ),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 36,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1,
                    ),
                  ),
                  TextSpan(
                    text: ' ${data.cardinalDirection}',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 36,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: ' ${settings.angleUnitSuffix.toUpperCase()}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          // Coordinates: converted to user's selected CoordinateFormat
          Text(
            coordsText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 2),
          // Live Location name
          Text(
            displayLocation,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Color _getFooterBgColor() {
    final mode = context.read<CompassViewModel>().selectedMode;
    switch (mode) {
      case CompassMode.night:
        return Colors.black;
      default:
        return AppColors.darkNavy;
    }
  }
}
