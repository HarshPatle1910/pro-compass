import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../components/app_actions.dart';
import '../../components/app_top_bar.dart';
import '../../components/rate_us_dialog.dart';
import '../../data/settings/settings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Settings screen for preferences, formats, language, diagnostics, and app info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppTopBar(
        title: l10n?.titleSettings ?? 'Settings',
        showBackButton: true,
        onMenuPressed: () => Navigator.pop(context),
      ),
      body: Consumer<SettingsRepository>(
        builder: (context, settings, _) {
          final activeLang = settings.appLanguage;
          final langSubtitle = activeLang.code.isEmpty
              ? (l10n?.systemDefault ?? 'System Default')
              : (activeLang.englishName == activeLang.nativeName
                  ? activeLang.nativeName
                  : '${activeLang.nativeName} (${activeLang.englishName})');

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // GENERAL section
                _sectionTitle(l10n?.sectionGeneral ?? 'GENERAL'),
                const SizedBox(height: 8),

                _settingRowCheckbox(
                  icon: Icons.brightness_high,
                  title: l10n?.keepScreenOn ?? 'Keep screen device on',
                  value: settings.keepScreenOn,
                  onChanged: (v) => settings.keepScreenOn = v,
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowCheckbox(
                  icon: Icons.vibration,
                  title: l10n?.enableVibration ?? 'Enable vibration services',
                  value: settings.enableVibration,
                  onChanged: (v) => settings.enableVibration = v,
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowChevron(
                  icon: Icons.language,
                  title: l10n?.languageSetting ?? 'Language',
                  subtitle: langSubtitle,
                  onTap: () => AppActions.showLanguageDialog(context, settings),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowChevron(
                  icon: Icons.location_on_outlined,
                  title: l10n?.coordinatesFormat ?? 'Coordinates Format',
                  subtitle:
                      '${settings.coordinateFormat.label} (${settings.coordinateFormat.example})',
                  onTap: () =>
                      _showCoordinateFormatDialog(context, settings, l10n),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowChevron(
                  icon: Icons.architecture,
                  title: l10n?.angleUnit ?? 'Angle Unit',
                  subtitle: _angleUnitLabel(settings.angleUnit, l10n),
                  onTap: () => _showAngleUnitDialog(context, settings, l10n),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowChevron(
                  icon: Icons.sensors,
                  title: l10n?.sensorStatusItem ?? 'Sensor Status',
                  onTap: () => Navigator.pushNamed(context, '/sensors'),
                ),

                const SizedBox(height: 24),

                // OTHERS section
                _sectionTitle(l10n?.sectionOthers ?? 'OTHERS'),
                const SizedBox(height: 8),

                _settingRowSimple(
                  Icons.thumb_up_outlined,
                  l10n?.rateUs ?? 'Rate Us',
                  () => RateUsDialog.show(context),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowSimple(
                  Icons.share_outlined,
                  l10n?.shareWithFriends ?? 'Share with friends',
                  () => AppActions.shareApp(context),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowSimple(
                  Icons.help_outline,
                  l10n?.customerSupport ?? 'Customer Support',
                  () => AppActions.showCustomerSupportDialog(context),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowSimple(
                  Icons.security,
                  l10n?.privacyPolicy ?? 'Privacy Policy',
                  () => Navigator.pushNamed(context, '/privacy-policy'),
                ),
                const Divider(color: AppColors.divider, indent: 56),

                _settingRowSimple(
                  Icons.description_outlined,
                  l10n?.termsConditions ?? 'Terms & Conditions',
                  () => Navigator.pushNamed(context, '/terms-conditions'),
                ),

                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _settingRowCheckbox({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: AppColors.textSecondary, size: 24),
      title: Text(title,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 15)),
      trailing: Checkbox(
        value: value,
        onChanged: (v) => onChanged(v ?? false),
      ),
      onTap: () => onChanged(!value),
    );
  }

  Widget _settingRowChevron({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: AppColors.textSecondary, size: 24),
      title: Text(title,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 15)),
      subtitle: subtitle != null
          ? Text(subtitle,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12))
          : null,
      trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
      onTap: onTap,
    );
  }

  Widget _settingRowSimple(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: AppColors.textSecondary, size: 24),
      title: Text(title,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 15)),
      onTap: onTap,
    );
  }

  void _showCoordinateFormatDialog(
    BuildContext context,
    SettingsRepository settings,
    AppLocalizations? l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C1C1C),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            l10n?.coordinatesFormat ?? 'Coordinates Format',
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: CoordinateFormat.values.map((fmt) {
              final isSelected = fmt == settings.coordinateFormat;
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected ? AppColors.cyanAccent : AppColors.textMuted,
                  size: 22,
                ),
                title: Text(
                  '${fmt.label} (${fmt.example})',
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                ),
                onTap: () {
                  settings.coordinateFormat = fmt;
                  Navigator.pop(ctx);
                },
              );
            }).toList(),
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.cyanAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(l10n?.cancel ?? 'CANCEL',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAngleUnitDialog(
    BuildContext context,
    SettingsRepository settings,
    AppLocalizations? l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C1C1C),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            l10n?.angleUnit ?? 'Angle Unit',
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: AngleUnit.values.map((unit) {
              final exampleVal = _angleExample(unit);
              final isSelected = unit == settings.angleUnit;
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected ? AppColors.cyanAccent : AppColors.textMuted,
                  size: 22,
                ),
                title: Text(
                  '${_angleUnitLabel(unit, l10n)} ($exampleVal)',
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                ),
                onTap: () {
                  settings.angleUnit = unit;
                  Navigator.pop(ctx);
                },
              );
            }).toList(),
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.cyanAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(l10n?.cancel ?? 'CANCEL',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        );
      },
    );
  }

  String _angleUnitLabel(AngleUnit unit, AppLocalizations? l10n) {
    return switch (unit) {
      AngleUnit.degree => l10n?.unitDegree ?? unit.label,
      AngleUnit.radians => l10n?.unitRadians ?? unit.label,
      AngleUnit.milliRadians => l10n?.unitMilliRadians ?? unit.label,
      AngleUnit.gradians => l10n?.unitGradians ?? unit.label,
    };
  }

  String _angleExample(AngleUnit unit) {
    switch (unit) {
      case AngleUnit.degree:
        return '273.0 deg';
      case AngleUnit.radians:
        return '4.76 rad';
      case AngleUnit.milliRadians:
        return '4765 mil';
      case AngleUnit.gradians:
        return '303.3 gon';
    }
  }
}
