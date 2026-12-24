import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../data/settings/settings_repository.dart';

/// Horizontal mode selector for compass visualization modes.
/// Shows Camera | Digital | Standard | Telescope | Night | Satellite | Map.
/// Selected mode has cyan text with an underline indicator.
class ModeSelector extends StatelessWidget {
  final CompassMode selectedMode;
  final ValueChanged<CompassMode> onModeChanged;

  const ModeSelector({
    super.key,
    required this.selectedMode,
    required this.onModeChanged,
  });

  String _modeLabel(CompassMode mode, AppLocalizations? l10n) {
    return switch (mode) {
      CompassMode.camera => l10n?.modeCamera ?? mode.label,
      CompassMode.digital => l10n?.modeDigital ?? mode.label,
      CompassMode.standard => l10n?.modeStandard ?? mode.label,
      CompassMode.telescope => l10n?.modeTelescope ?? mode.label,
      CompassMode.night => l10n?.modeNight ?? mode.label,
      CompassMode.satellite => l10n?.modeSatellite ?? mode.label,
      CompassMode.map => l10n?.modeMap ?? mode.label,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      height: 44,
      color: AppColors.darkNavy,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: CompassMode.values.map((mode) {
            final isSelected = mode == selectedMode;
            return GestureDetector(
              onTap: () => onModeChanged(mode),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      _modeLabel(mode, l10n),
                      style: TextStyle(
                        color:
                            isSelected ? AppColors.cyanAccent : AppColors.textSecondary,
                        fontSize: 14,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 3,
                      width: 28,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.cyanAccent
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
