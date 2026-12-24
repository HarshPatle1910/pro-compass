import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../../../data/settings/settings_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../../theme/app_colors.dart';
import '../painters/compass_painter.dart';

/// Satellite compass mode – live satellite imagery background centered on user's location with compass overlay.
class SatelliteCompass extends StatefulWidget {
  final double heading;

  const SatelliteCompass({super.key, required this.heading});

  @override
  State<SatelliteCompass> createState() => _SatelliteCompassState();
}

class _SatelliteCompassState extends State<SatelliteCompass> {
  final MapController _mapCtrl = MapController();
  StreamSubscription<Position>? _positionSub;
  Position? _position;
  bool _following = true;
  bool _isMapReady = false;

  static const _defaultLat = 17.3924;
  static const _defaultLng = 78.3400;

  @override
  void initState() {
    super.initState();
    _startLocation();
  }

  @override
  void dispose() {
    _positionSub?.cancel();
    super.dispose();
  }

  void _safeMove(LatLng target, double zoom) {
    if (!_isMapReady) return;
    try {
      _mapCtrl.move(target, zoom);
    } catch (_) {}
  }

  Future<void> _startLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return;
      }

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      try {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 8),
          ),
        );
        if (mounted) {
          setState(() => _position = pos);
          _safeMove(LatLng(pos.latitude, pos.longitude), 16);
        }
      } catch (_) {}

      await _positionSub?.cancel();
      _positionSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 5,
        ),
      ).listen(
        (pos) {
          if (!mounted) return;
          setState(() => _position = pos);
          if (_following) {
            _safeMove(LatLng(pos.latitude, pos.longitude), 16);
          }
        },
        onError: (_) {},
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final pos = _position;
    final center = pos != null
        ? LatLng(pos.latitude, pos.longitude)
        : const LatLng(_defaultLat, _defaultLng);

    return Stack(
      children: [
        // Live Esri Satellite Imagery Map Background
        FlutterMap(
          mapController: _mapCtrl,
          options: MapOptions(
            initialCenter: center,
            initialZoom: 16,
            onMapReady: () {
              _isMapReady = true;
              if (_position != null) {
                _safeMove(
                  LatLng(_position!.latitude, _position!.longitude),
                  16,
                );
              }
            },
            onPositionChanged: (camera, hasGesture) {
              if (hasGesture && _following) {
                setState(() => _following = false);
              }
            },
          ),
          children: [
            TileLayer(
              urlTemplate:
                  'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
              userAgentPackageName: 'com.procompass.pro_compass',
            ),
            if (pos != null)
              MarkerLayer(
                markers: [
                  Marker(
                    point: LatLng(pos.latitude, pos.longitude),
                    width: 24,
                    height: 24,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.cyanAccent,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.cyanAccent.withValues(alpha: 0.5),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),

        // Compass Overlay
        IgnorePointer(
          child: Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: CustomPaint(
                  painter: CompassPainter(
                    heading: widget.heading,
                    style: CompassStyle.satellite,
                  ),
                ),
              ),
            ),
          ),
        ),

        // Recenter FAB
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton(
            heroTag: 'sat_recenter_fab',
            backgroundColor: AppColors.fabBlue,
            elevation: 6,
            onPressed: () async {
              if (context.read<SettingsRepository>().enableVibration) {
                HapticFeedback.mediumImpact();
              }
              setState(() => _following = true);
              if (_position != null) {
                _safeMove(
                  LatLng(_position!.latitude, _position!.longitude),
                  16,
                );
              } else {
                try {
                  final permission = await Geolocator.checkPermission();
                  if (permission != LocationPermission.whileInUse &&
                      permission != LocationPermission.always) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            AppLocalizations.of(context)
                                    ?.locationPermissionCenterMap ??
                                'Location permission is required to center map.',
                          ),
                          backgroundColor: AppColors.darkNavyCard,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                    return;
                  }
                  final posFix = await Geolocator.getCurrentPosition(
                    locationSettings: const LocationSettings(
                      accuracy: LocationAccuracy.high,
                      timeLimit: Duration(seconds: 5),
                    ),
                  );
                  if (mounted) {
                    setState(() => _position = posFix);
                    _safeMove(
                      LatLng(posFix.latitude, posFix.longitude),
                      16,
                    );
                  }
                } catch (_) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.of(context)?.unableToAcquireGps ??
                              'Unable to acquire GPS fix right now.',
                        ),
                        backgroundColor: AppColors.darkNavyCard,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              }
            },
            child: const Icon(Icons.my_location, color: Colors.white, size: 24),
          ),
        ),
      ],
    );
  }
}
