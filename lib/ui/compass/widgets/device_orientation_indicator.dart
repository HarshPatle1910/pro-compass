import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../../theme/app_colors.dart';

/// Thresholds for "good" device hold angles.
/// Compass accuracy degrades significantly when the phone is tilted.
/// Ideal: device flat or close to flat (pitch & roll near 0°).
/// Max acceptable tilt: ±15° before a warning is shown.
const double _kWarningTiltDeg = 15.0;
const double _kBadTiltDeg = 30.0;

/// Determines the quality of the device hold based on pitch & roll.
enum HoldQuality { good, warning, bad }

HoldQuality _holdQuality(double pitch, double roll) {
  if (!pitch.isFinite || !roll.isFinite) return HoldQuality.good;
  final tilt = math.sqrt(pitch * pitch + roll * roll);
  if (tilt <= _kWarningTiltDeg) return HoldQuality.good;
  if (tilt <= _kBadTiltDeg) return HoldQuality.warning;
  return HoldQuality.bad;
}

/// Overlaid widget that shows an orientation guidance banner + tilt bubble
/// when the device is not held flat enough for accurate compass readings.
///
/// It disappears automatically once the device is held correctly.
class DeviceOrientationIndicator extends StatefulWidget {
  final double pitch;
  final double roll;

  const DeviceOrientationIndicator({
    super.key,
    required this.pitch,
    required this.roll,
  });

  @override
  State<DeviceOrientationIndicator> createState() =>
      _DeviceOrientationIndicatorState();
}

class _DeviceOrientationIndicatorState
    extends State<DeviceOrientationIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
      value: 1.0,
    );
    _pulseAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
    );
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant DeviceOrientationIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  void _syncAnimation() {
    final shouldPulse =
        _holdQuality(widget.pitch, widget.roll) == HoldQuality.bad;
    if (shouldPulse && !_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    } else if (!shouldPulse && _pulse.isAnimating) {
      _pulse.stop();
      _pulse.value = 1.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quality = _holdQuality(widget.pitch, widget.roll);

    // Don't show anything when device is held well
    if (quality == HoldQuality.good) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context);
    final isWarning = quality == HoldQuality.warning;
    final color = isWarning ? AppColors.warningAmber : AppColors.needleRed;
    final icon = isWarning ? Icons.screen_rotation_outlined : Icons.warning_rounded;
    final message = _buildMessage(widget.pitch, widget.roll, isWarning, l10n);

    return Positioned(
      top: 12,
      left: 12,
      right: 12,
      child: Column(
        children: [
          // ── Banner ──────────────────────────────────────────────────
          AnimatedBuilder(
            animation: _pulseAnim,
            builder: (_, child) => Transform.scale(
              scale: quality == HoldQuality.bad ? _pulseAnim.value : 1.0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  border: Border.all(
                    color: color.withValues(alpha: 0.5),
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(icon, color: color, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        message,
                        style: TextStyle(
                          color: color,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ── Tilt Bubble Visualizer ───────────────────────────────────
          _TiltBubble(
            pitch: widget.pitch,
            roll: widget.roll,
            quality: quality,
          ),
        ],
      ),
    );
  }

  String _buildMessage(
    double pitch,
    double roll,
    bool isWarning,
    AppLocalizations? l10n,
  ) {
    final absPitch = pitch.abs();
    final absRoll = roll.abs();

    final List<String> hints = [];

    if (absPitch > _kWarningTiltDeg) {
      if (pitch > 0) {
        hints.add(l10n?.tiltAwayFromYou ?? 'Tilt top of device away from you');
      } else {
        hints.add(l10n?.tiltTowardYou ?? 'Tilt top of device toward you');
      }
    }
    if (absRoll > _kWarningTiltDeg) {
      if (roll > 0) {
        hints.add(l10n?.tiltRightDown ?? 'Tilt device right side down');
      } else {
        hints.add(l10n?.tiltLeftDown ?? 'Tilt device left side down');
      }
    }

    if (hints.isEmpty) {
      return isWarning
          ? (l10n?.tiltHoldMoreLevel ?? 'Hold device more level for accuracy.')
          : (l10n?.tiltTooTilted ?? 'Device is too tilted — hold it flat!');
    }

    return hints.join(' • ') +
        (isWarning
            ? (l10n?.tiltSlightSuffix ?? ' — slight tilt may affect accuracy.')
            : (l10n?.tiltLargeSuffix ?? ' — tilt is too large!'));
  }
}

/// A small visual bubble that shows the tilt direction as a bubble
/// inside a circle — like a spirit level, but compact.
class _TiltBubble extends StatelessWidget {
  final double pitch;
  final double roll;
  final HoldQuality quality;

  const _TiltBubble({
    required this.pitch,
    required this.roll,
    required this.quality,
  });

  @override
  Widget build(BuildContext context) {
    const containerSize = 72.0;
    const bubbleSize = 16.0;
    const maxOffset = (containerSize / 2) - (bubbleSize / 2) - 4;

    // Clamp and normalize offsets (pitch maps to Y, roll maps to X)
    final dx = (roll / 45.0).clamp(-1.0, 1.0) * maxOffset;
    final dy = (-pitch / 45.0).clamp(-1.0, 1.0) * maxOffset; // invert: tilt forward = bubble moves up

    final isGood = quality == HoldQuality.good;
    final ringColor = isGood
        ? AppColors.sensorExcellent
        : (quality == HoldQuality.warning
            ? AppColors.warningAmber
            : AppColors.needleRed);
    final bubbleColor = ringColor;

    return Container(
      width: containerSize,
      height: containerSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ringColor.withValues(alpha: 0.6),
          width: 1.5,
        ),
        color: Colors.black.withValues(alpha: 0.35),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Center crosshair dot
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.3),
            ),
          ),
          // Horizontal line
          Container(
            width: containerSize * 0.6,
            height: 0.5,
            color: Colors.white.withValues(alpha: 0.2),
          ),
          // Vertical line
          Container(
            width: 0.5,
            height: containerSize * 0.6,
            color: Colors.white.withValues(alpha: 0.2),
          ),
          // Tilt bubble
          Transform.translate(
            offset: Offset(dx, dy),
            child: Container(
              width: bubbleSize,
              height: bubbleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bubbleColor.withValues(alpha: 0.85),
                boxShadow: [
                  BoxShadow(
                    color: bubbleColor.withValues(alpha: 0.5),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
