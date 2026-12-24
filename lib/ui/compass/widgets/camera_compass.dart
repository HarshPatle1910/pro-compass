import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../painters/compass_painter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../theme/app_colors.dart';

/// Camera compass mode – shows live camera feed behind the compass overlay.
/// Handles runtime permissions, camera lifecycle, and graceful fallback.
class CameraCompass extends StatefulWidget {
  final double heading;

  const CameraCompass({super.key, required this.heading});

  @override
  State<CameraCompass> createState() => _CameraCompassState();
}

class _CameraCompassState extends State<CameraCompass>
    with WidgetsBindingObserver {
  CameraController? _controller;
  bool _isInitialized = false;
  bool _isPermissionDenied = false;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _disposeCamera(notify: false);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _disposeCamera();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera();
    }
  }

  Future<void> _disposeCamera({bool notify = true}) async {
    final controller = _controller;
    _controller = null;
    if (notify && mounted) {
      setState(() {
        _isInitialized = false;
      });
    } else {
      _isInitialized = false;
    }
    if (controller != null) {
      try {
        await controller.dispose();
      } catch (e) {
        debugPrint('Safe camera disposal: $e');
      }
    }
  }

  Future<void> _initCamera() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _isPermissionDenied = false;
    });

    try {
      // 1. Check and request camera permission
      final status = await Permission.camera.request();
      if (!status.isGranted) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _isPermissionDenied = true;
          });
        }
        return;
      }

      // 2. Discover available cameras
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _errorMessage = 'No camera found on this device.';
          });
        }
        return;
      }

      // 3. Pick the back camera, or fallback to first available
      final backCamera = cameras.firstWhere(
        (cam) => cam.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      // 4. Initialize CameraController
      final controller = CameraController(
        backCamera,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      _controller = controller;
      await controller.initialize();

      if (mounted) {
        setState(() {
          _isInitialized = true;
          _isLoading = false;
          _isPermissionDenied = false;
          _errorMessage = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isInitialized = false;
          _errorMessage = 'Could not start camera: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Live Camera Preview or Fallback View
          if (_isInitialized && _controller != null && _controller!.value.isInitialized)
            _buildCameraPreview()
          else if (_isLoading)
            _buildLoadingView()
          else if (_isPermissionDenied)
            _buildPermissionDeniedView()
          else
            _buildErrorView(),

          // 2. Compass overlay with transparent center
          Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: CustomPaint(
                  painter: CompassPainter(
                    heading: widget.heading,
                    style: CompassStyle.camera,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraPreview() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final previewSize = _controller!.value.previewSize;
        double previewAspect = _controller!.value.aspectRatio;
        if (previewSize != null && previewSize.width > 0 && previewSize.height > 0) {
          // In portrait orientation, the sensor dimension aspect ratio is height/width
          previewAspect = previewSize.height / previewSize.width;
        }
        if (!previewAspect.isFinite || previewAspect <= 0) {
          previewAspect = 1.0;
        }

        return ClipRect(
          child: SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxWidth / previewAspect,
                child: CameraPreview(_controller!),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingView() {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: AppColors.cyanAccent),
          const SizedBox(height: 16),
          Text(
            l10n?.startingCamera ?? 'Starting camera...',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionDeniedView() {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.darkNavyCard,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                size: 40,
                color: AppColors.cyanAccent,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n?.cameraPermissionRequired ?? 'Camera Permission Required',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n?.cameraPermissionDesc ??
                  'To view the live compass overlay on your surroundings, please grant camera access.',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                try {
                  final status = await Permission.camera.request();
                  if (status.isPermanentlyDenied) {
                    await openAppSettings();
                  } else {
                    _initCamera();
                  }
                } catch (_) {
                  if (mounted) {
                    setState(() {
                      _errorMessage = 'Could not request camera permission.';
                    });
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.cyanAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              icon: const Icon(Icons.check, size: 18),
              label: Text(
                l10n?.grantPermission ?? 'Grant Permission',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView() {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.videocam_off_outlined,
              size: 44,
              color: AppColors.textMuted,
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage ?? (l10n?.cameraUnavailable ?? 'Camera preview unavailable'),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: _initCamera,
              icon: const Icon(Icons.refresh, color: AppColors.cyanAccent, size: 18),
              label: Text(
                l10n?.retry ?? 'Retry',
                style: const TextStyle(color: AppColors.cyanAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
