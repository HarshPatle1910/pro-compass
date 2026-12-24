import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/settings/settings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Live Location screen with OpenStreetMap tiles and real GPS.
class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen>
    with AutomaticKeepAliveClientMixin {
  final MapController _mapCtrl = MapController();
  StreamSubscription<Position>? _positionSub;

  Position? _position;
  bool _isLoading = true;
  String? _error;
  bool _following = true;
  bool _isMapReady = false;

  static const _defaultLat = 17.3924; // fallback
  static const _defaultLng = 78.3400;

  @override
  bool get wantKeepAlive => true;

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
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Check/request permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _error =
              'Location permission denied.\nGrant permission to view your live GPS position.';
        });
        return;
      }
      if (permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _error =
              'Location permission permanently denied.\nEnable it in Settings.';
        });
        return;
      }

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _error = 'Location services are disabled.\nPlease enable GPS.';
        });
        return;
      }

      // Get initial fix
      try {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 10),
          ),
        );
        if (mounted) {
          setState(() {
            _position = pos;
            _isLoading = false;
          });
          if (_following) {
            _safeMove(LatLng(pos.latitude, pos.longitude), 16);
          }
        }
      } catch (_) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }

      // Stream updates
      await _positionSub?.cancel();
      _positionSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 5,
        ),
      ).listen(
        (pos) {
          if (!mounted) return;
          setState(() {
            _position = pos;
            _error = null;
          });
          if (_following) {
            _safeMove(LatLng(pos.latitude, pos.longitude), 16);
          }
        },
        onError: (_) {
          if (mounted && _position == null) {
            setState(() {
              _isLoading = false;
              _error = 'Unable to retrieve GPS updates.\nPlease retry.';
            });
          }
        },
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = 'Unable to access location services.\nPlease retry.';
        });
      }
    }
  }

  String _formatSpeed(double? speedMs) {
    if (speedMs == null || !speedMs.isFinite || speedMs < 0) return '0.0 km/h';
    final kmh = (speedMs * 3.6).toStringAsFixed(1);
    return '$kmh km/h';
  }

  String _formatAlt(double? alt) {
    if (alt == null || !alt.isFinite) return '—';
    final m = alt.round();
    final ft = (alt * 3.28084).round();
    return '${m}m ($ft ft)';
  }

  void _recenter() {
    setState(() => _following = true);
    if (_position != null) {
      _safeMove(LatLng(_position!.latitude, _position!.longitude), 16);
    }
  }

  Future<void> _copyCoords(SettingsRepository settings) async {
    final pos = _position;
    if (pos == null) return;
    final text = settings.formatCoordinates(pos.latitude, pos.longitude);
    try {
      await Clipboard.setData(ClipboardData(text: text));
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.copiedMessage(text) ?? 'Copied: $text'),
          duration: const Duration(seconds: 2),
          backgroundColor: AppColors.darkNavyCard,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.unableToCopy ?? 'Unable to copy coordinates.'),
          backgroundColor: AppColors.darkNavyCard,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _shareLocation(SettingsRepository settings) async {
    final pos = _position;
    if (pos == null) return;
    final lat = pos.latitude.toStringAsFixed(6);
    final lng = pos.longitude.toStringAsFixed(6);
    try {
      await Share.share(
        'My location:\nhttps://maps.openstreetmap.org/?mlat=$lat&mlon=$lng\n'
        '${settings.formatCoordinates(pos.latitude, pos.longitude)}',
      );
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              l10n?.unableToShare ?? 'Unable to open share menu right now.'),
          backgroundColor: AppColors.darkNavyCard,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _sharePin() async {
    final pos = _position;
    if (pos == null) return;
    final lat = pos.latitude.toStringAsFixed(6);
    final lng = pos.longitude.toStringAsFixed(6);
    try {
      await Share.share('https://maps.openstreetmap.org/?mlat=$lat&mlon=$lng');
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.unableToSharePin ?? 'Unable to share map pin.'),
          backgroundColor: AppColors.darkNavyCard,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    final pos = _position;
    final center = pos != null
        ? LatLng(pos.latitude, pos.longitude)
        : const LatLng(_defaultLat, _defaultLng);

    return Container(
      color: AppColors.darkNavy,
      child: Column(
        children: [
          // ── Map ────────────────────────────────────────────────
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapCtrl,
                  options: MapOptions(
                    initialCenter: center,
                    initialZoom: 15,
                    onMapReady: () {
                      _isMapReady = true;
                      if (_position != null && _following) {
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
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.procompass.pro_compass',
                    ),
                    if (pos != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(pos.latitude, pos.longitude),
                            width: 40,
                            height: 40,
                            child: _LocationMarker(
                                accuracy: pos.accuracy),
                          ),
                        ],
                      ),
                  ],
                ),

                // Loading overlay
                if (_isLoading)
                  Positioned.fill(
                    child: Container(
                      color: AppColors.darkNavy.withValues(alpha: 0.7),
                      child: const Center(
                        child: CircularProgressIndicator(
                            color: AppColors.cyanAccent),
                      ),
                    ),
                  ),

                // Error overlay
                if (_error != null)
                  Positioned.fill(
                    child: Container(
                      color: AppColors.darkNavy.withValues(alpha: 0.85),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.location_off,
                              size: 52, color: AppColors.textMuted),
                          const SizedBox(height: 16),
                          Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: AppColors.textSecondary, fontSize: 14),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _startLocation,
                            icon: const Icon(Icons.refresh),
                            label: Text(l10n?.retry ?? 'Retry'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.cyanAccent,
                              foregroundColor: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Recenter FAB
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: Column(
                    children: [
                      _mapButton(
                        icon: Icons.add,
                        onTap: () {
                          if (_isMapReady) {
                            _safeMove(
                              _mapCtrl.camera.center,
                              (_mapCtrl.camera.zoom + 1).clamp(2, 18),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 8),
                      _mapButton(
                        icon: Icons.remove,
                        onTap: () {
                          if (_isMapReady) {
                            _safeMove(
                              _mapCtrl.camera.center,
                              (_mapCtrl.camera.zoom - 1).clamp(2, 18),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 8),
                      _mapButton(
                        icon: _following
                            ? Icons.my_location
                            : Icons.location_searching,
                        iconColor: _following
                            ? AppColors.cyanAccent
                            : AppColors.textMuted,
                        onTap: _recenter,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Info Card ─────────────────────────────────────────
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              color: AppColors.darkNavy,
              child: pos == null
                  ? Center(
                      child: Text(
                        l10n?.waitingForGpsSignal ?? 'Waiting for GPS signal…',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    )
                  : Consumer<SettingsRepository>(
                      builder: (context, settings, _) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Accuracy chip
                            _accuracyChip(pos.accuracy, l10n),
                            const SizedBox(height: 12),

                            Expanded(
                              child: _infoGrid(pos, settings, l10n),
                            ),

                            const SizedBox(height: 12),

                            // Action buttons
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                              children: [
                                _actionButton(
                                    Icons.copy_rounded,
                                    l10n?.copyAction ?? 'Copy',
                                    AppColors.copyPurple,
                                    () => _copyCoords(settings)),
                                _actionButton(
                                    Icons.share,
                                    l10n?.shareAction ?? 'Share',
                                    AppColors.shareGreen,
                                    () => _shareLocation(settings)),
                                _actionButton(
                                    Icons.location_on,
                                    l10n?.sharePinAction ?? 'Share Pin',
                                    AppColors.sharePinRed,
                                    _sharePin),
                              ],
                            ),
                            const SizedBox(height: 4),
                          ],
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoGrid(
    Position pos,
    SettingsRepository settings,
    AppLocalizations? l10n,
  ) {
    String latStr;
    String lngStr;
    final formatted = settings.formatCoordinates(pos.latitude, pos.longitude);
    if (settings.coordinateFormat == CoordinateFormat.utm ||
        settings.coordinateFormat == CoordinateFormat.mgrs) {
      latStr = formatted;
      lngStr = settings.coordinateFormat.label;
    } else {
      final parts = formatted.split(', ');
      latStr = parts.isNotEmpty ? parts[0] : pos.latitude.toStringAsFixed(4);
      lngStr = parts.length > 1 ? parts[1] : pos.longitude.toStringAsFixed(4);
    }

    final rows = [
      (
        settings.coordinateFormat == CoordinateFormat.utm ||
                settings.coordinateFormat == CoordinateFormat.mgrs
            ? (l10n?.gridRefLabel ?? 'Grid Ref')
            : (l10n?.latitudeLabel ?? 'Latitude'),
        latStr
      ),
      (
        settings.coordinateFormat == CoordinateFormat.utm ||
                settings.coordinateFormat == CoordinateFormat.mgrs
            ? (l10n?.formatLabel ?? 'Format')
            : (l10n?.longitudeLabel ?? 'Longitude'),
        lngStr
      ),
      (l10n?.altitudeLabel ?? 'Altitude', _formatAlt(pos.altitude)),
      (l10n?.speedLabel ?? 'Speed', _formatSpeed(pos.speed)),
      (l10n?.headingLabel ?? 'Heading', settings.formatAngle(pos.heading)),
    ];
    return Column(
      children: rows
          .map(
            (r) => Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    r.$1,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      r.$2,
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _accuracyChip(double accuracy, AppLocalizations? l10n) {
    Color color;
    String label;
    if (accuracy < 5) {
      color = AppColors.sensorExcellent;
      label = l10n?.excellentGps ?? 'Excellent GPS';
    } else if (accuracy < 20) {
      color = AppColors.warningAmber;
      label = l10n?.goodGps(accuracy.round()) ?? 'Good GPS  ±${accuracy.round()}m';
    } else {
      color = AppColors.needleRed;
      label = l10n?.weakGps(accuracy.round()) ?? 'Weak GPS  ±${accuracy.round()}m';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.gps_fixed, size: 14, color: color),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _mapButton({
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon,
              size: 22, color: iconColor ?? const Color(0xFF555555)),
        ),
      ),
    );
  }

  Widget _actionButton(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}

/// Animated location pin marker with accuracy circle.
class _LocationMarker extends StatefulWidget {
  final double accuracy;
  const _LocationMarker({required this.accuracy});

  @override
  State<_LocationMarker> createState() => _LocationMarkerState();
}

class _LocationMarkerState extends State<_LocationMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Pulse ring
        AnimatedBuilder(
          animation: _pulseAnim,
          builder: (_, _) => Container(
            width: 40 * _pulseAnim.value,
            height: 40 * _pulseAnim.value,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cyanAccent
                  .withValues(alpha: 0.15 * _pulseAnim.value),
              border: Border.all(
                color: AppColors.cyanAccent.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
          ),
        ),
        // Dot
        Container(
          width: 14,
          height: 14,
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
      ],
    );
  }
}
