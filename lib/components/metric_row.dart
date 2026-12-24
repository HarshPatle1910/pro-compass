import 'package:flutter/material.dart';
import '../domain/model/compass_data.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

/// Compact information row showing magnetic field STRENGTH and sensor accuracy.
/// Displayed immediately below the mode selector on the Compass screen.
class MetricRow extends StatelessWidget {
  final double strengthMicroTesla;
  final SensorAccuracy accuracy;

  const MetricRow({
    super.key,
    required this.strengthMicroTesla,
    required this.accuracy,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: AppColors.darkNavy,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // STRENGTH
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.strengthLabel ?? 'STRENGTH',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 2),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: strengthMicroTesla.round().toString(),
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const TextSpan(
                      text: ' μT',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // ACCURACY chip
          const SizedBox(width: 12),
          Flexible(child: _AccuracyChip(accuracy: accuracy)),
        ],
      ),
    );
  }
}

/// Colored accuracy badge shown in the MetricRow.
class _AccuracyChip extends StatelessWidget {
  final SensorAccuracy accuracy;

  const _AccuracyChip({required this.accuracy});

  ({Color color, String label, IconData icon}) _props(AppLocalizations? l10n) {
    switch (accuracy) {
      case SensorAccuracy.high:
        return (
          color: AppColors.sensorExcellent,
          label: l10n?.accuracyHigh ?? 'High Accuracy',
          icon: Icons.gps_fixed,
        );
      case SensorAccuracy.medium:
        return (
          color: AppColors.warningAmber,
          label: l10n?.accuracyMedium ?? 'Medium Accuracy',
          icon: Icons.gps_not_fixed,
        );
      case SensorAccuracy.low:
        return (
          color: AppColors.needleRed,
          label: l10n?.accuracyLow ?? 'Low Accuracy',
          icon: Icons.gps_off,
        );
      case SensorAccuracy.unreliable:
        return (
          color: AppColors.textMuted,
          label: l10n?.accuracyUnreliable ?? 'Unreliable',
          icon: Icons.sensors_off_outlined,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _props(AppLocalizations.of(context));
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: p.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(p.icon, size: 13, color: p.color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              p.label,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                color: p.color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
