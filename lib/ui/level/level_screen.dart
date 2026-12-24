import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../../data/settings/settings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Level / Inclinometer screen.
/// Dual-axis spirit level with angle readout, pitch/roll individual values,
/// and a "perfectly level" celebration banner.
class LevelScreen extends StatefulWidget {
  const LevelScreen({super.key});

  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  StreamSubscription<AccelerometerEvent>? _sub;

  double _smoothPitch = 0;
  double _smoothRoll = 0;
  String? _sensorError;

  static const double _alpha = 0.12;
  static const double _levelThreshold = 1.5; // degrees

  bool _wasLevel = false;

  @override
  void initState() {
    super.initState();
    _startAccelerometer();
  }

  void _startAccelerometer() {
    _sub?.cancel();
    setState(() => _sensorError = null);

    try {
      _sub = accelerometerEventStream().listen(
        (event) {
          if (!mounted) return;
          final pitch = math.atan2(event.y, event.z) * (180 / math.pi);
          final roll = math.atan2(
                -event.x,
                math.sqrt(event.y * event.y + event.z * event.z),
              ) *
              (180 / math.pi);
          if (!pitch.isFinite || !roll.isFinite) return;

          _smoothPitch = _smoothPitch + _alpha * (pitch - _smoothPitch);
          _smoothRoll = _smoothRoll + _alpha * (roll - _smoothRoll);

          final tilt = math.sqrt(
              _smoothPitch * _smoothPitch + _smoothRoll * _smoothRoll);
          final isLevel = tilt < _levelThreshold;

          if (isLevel && !_wasLevel) {
            if (context.read<SettingsRepository>().enableVibration) {
              HapticFeedback.mediumImpact();
            }
          }
          _wasLevel = isLevel;

          setState(() {});
        },
        onError: (Object _) {
          if (!mounted) return;
          setState(() {
            _sensorError =
                'Accelerometer sensor unavailable or not responding on this device.';
          });
        },
      );
    } catch (_) {
      _sensorError = 'Accelerometer sensor is not available on this device.';
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Color _bubbleColor(double tilt) {
    if (tilt < _levelThreshold) return AppColors.sensorExcellent;
    if (tilt < 10) return AppColors.warningAmber;
    return AppColors.needleRed;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_sensorError != null) {
      return Container(
        color: AppColors.darkNavy,
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.sensors_off,
                  size: 52, color: AppColors.textMuted),
              const SizedBox(height: 16),
              Text(
                l10n?.accelerometerUnavailable ?? _sensorError!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _startAccelerometer,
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
      );
    }

    final tilt = math.sqrt(
        _smoothPitch * _smoothPitch + _smoothRoll * _smoothRoll);
    final isLevel = tilt < _levelThreshold;
    final bubbleColor = _bubbleColor(tilt);

    return Container(
      color: AppColors.darkNavy,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),

            // ── "Perfectly Level" Banner ───────────────────────
            AnimatedOpacity(
              opacity: isLevel ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 250),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.sensorExcellent.withValues(alpha: 0.12),
                  border: Border.all(
                    color: AppColors.sensorExcellent.withValues(alpha: 0.4),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_outline,
                        color: AppColors.sensorExcellent, size: 18),
                    const SizedBox(width: 8),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          l10n?.perfectlyLevel ?? 'Perfectly Level!',
                          style: const TextStyle(
                            color: AppColors.sensorExcellent,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Spirit Level Visualizer ────────────────────────
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final levelSize = math
                      .min(constraints.maxWidth, constraints.maxHeight)
                      .clamp(100.0, 320.0) *
                      0.86;
                  return Center(
                    child: _SpiritLevel(
                      pitch: _smoothPitch,
                      roll: _smoothRoll,
                      bubbleColor: bubbleColor,
                      containerSize: levelSize,
                    ),
                  );
                },
              ),
            ),

            // ── Individual Readouts ────────────────────────────
            Consumer<SettingsRepository>(
              builder: (context, settings, _) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _readoutCard(
                        l10n?.pitchLabel ?? 'PITCH',
                        settings.formatAngle(_smoothPitch),
                        Icons.swap_vert,
                      ),
                      const SizedBox(width: 10),
                      _readoutCard(
                        l10n?.rollLabel ?? 'ROLL',
                        settings.formatAngle(_smoothRoll),
                        Icons.swap_horiz,
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            // ── Combined Angle ─────────────────────────────────
            Consumer<SettingsRepository>(
              builder: (context, settings, _) {
                return Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.darkNavyCard,
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: bubbleColor.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        l10n?.totalTiltLabel ?? 'TOTAL TILT',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: AnimatedDefaultTextStyle(
                          style: TextStyle(
                            color: bubbleColor,
                            fontSize: 42,
                            fontWeight: FontWeight.w200,
                            letterSpacing: -1,
                          ),
                          duration: const Duration(milliseconds: 200),
                          child: Text(settings.formatAngle(tilt)),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isLevel
                            ? (l10n?.levelLabel ?? 'Level')
                            : _tiltDescription(tilt, l10n),
                        style: TextStyle(
                          color: bubbleColor.withValues(alpha: 0.8),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _readoutCard(String label, String formattedAngle, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.darkNavyCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider, width: 0.5),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.cyanAccent, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      formattedAngle,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _tiltDescription(double tilt, AppLocalizations? l10n) {
    if (tilt < 5) return l10n?.nearlyLevel ?? 'Nearly level';
    if (tilt < 15) return l10n?.slightlyTilted ?? 'Slightly tilted';
    if (tilt < 30) return l10n?.moderatelyTilted ?? 'Moderately tilted';
    if (tilt < 60) return l10n?.heavilyTilted ?? 'Heavily tilted';
    return l10n?.verticalLabel ?? 'Vertical';
  }
}

/// The spirit-level visualizer: a square field with a bubble
/// that moves according to pitch/roll, plus crosshairs.
class _SpiritLevel extends StatelessWidget {
  final double pitch;
  final double roll;
  final Color bubbleColor;
  final double containerSize;

  const _SpiritLevel({
    required this.pitch,
    required this.roll,
    required this.bubbleColor,
    required this.containerSize,
  });

  @override
  Widget build(BuildContext context) {
    const bubbleSize = 36.0;
    final maxOffset = (containerSize / 2) - (bubbleSize / 2) - 8;

    final dx = (roll / 45.0).clamp(-1.0, 1.0) * maxOffset;
    final dy = (-pitch / 45.0).clamp(-1.0, 1.0) * maxOffset;

    return Container(
      width: containerSize,
      height: containerSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.darkNavyCard,
        border: Border.all(
          color: AppColors.divider,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyanAccent.withValues(alpha: 0.05),
            blurRadius: 30,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer ring guideline
          _ring(containerSize * 0.88, AppColors.divider.withValues(alpha: 0.5)),
          _ring(containerSize * 0.6, AppColors.divider.withValues(alpha: 0.3)),
          _ring(containerSize * 0.3, AppColors.divider.withValues(alpha: 0.2)),

          // Crosshair H
          Container(
            width: containerSize * 0.8,
            height: 0.5,
            color: AppColors.textMuted.withValues(alpha: 0.3),
          ),
          // Crosshair V
          Container(
            width: 0.5,
            height: containerSize * 0.8,
            color: AppColors.textMuted.withValues(alpha: 0.3),
          ),

          // Cardinal N/S/E/W
          _cardinal('N', Alignment.topCenter, const Offset(0, 14)),
          _cardinal('S', Alignment.bottomCenter, const Offset(0, -14)),
          _cardinal('W', Alignment.centerLeft, const Offset(14, 0)),
          _cardinal('E', Alignment.centerRight, const Offset(-14, 0)),

          // Bubble
          Transform.translate(
            offset: Offset(dx, dy),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 80),
              width: bubbleSize,
              height: bubbleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bubbleColor.withValues(alpha: 0.25),
                border: Border.all(color: bubbleColor, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: bubbleColor.withValues(alpha: 0.5),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),

          // Center target
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cyanAccent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _ring(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 0.8),
      ),
    );
  }

  Widget _cardinal(String label, Alignment align, Offset offset) {
    return Align(
      alignment: align,
      child: Transform.translate(
        offset: offset,
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.textMuted.withValues(alpha: 0.5),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
