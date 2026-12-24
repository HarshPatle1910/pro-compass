import 'package:flutter/material.dart';
import '../../components/app_top_bar.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Production-ready, Google Play Store compliant Privacy Policy screen.
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const String lastUpdated = 'December 24, 2026';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppTopBar(
        title: AppLocalizations.of(context)?.titlePrivacyPolicy ??
            'Privacy Policy',
        showBackButton: true,
        onMenuPressed: () => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            _buildHeaderCard(),
            const SizedBox(height: 20),

            _buildSection(
              title: '1. Overview & Commitment',
              content:
                  'ProCompass ("the App") is developed with a strict privacy-first design. '
                  'All sensor readings, camera visuals, and navigation calculations occur locally on your device. '
                  'The App contains NO ads, NO ad SDKs, NO user accounts, and does NOT collect, store, or sell personally identifiable information on developer servers.',
              icon: Icons.shield_outlined,
            ),

            _buildSection(
              title: '2. Device Permissions & Usage',
              content:
                  'To deliver accurate digital compass navigation, inclinometer leveling, live mapping, and weather forecasting, the App requests the following permissions:\n\n'
                  '• Location (ACCESS_FINE_LOCATION & ACCESS_COARSE_LOCATION):\n'
                  'Used in real time to calculate true geographic north, determine magnetic declination, format coordinates (DD, DMS, DDM, UTM, MGRS), determine altitude/speed, and retrieve local weather forecast. Your location data is processed solely in volatile device memory and is never logged or saved to any external database.\n\n'
                  '• Camera (CAMERA):\n'
                  'Used exclusively in the "Camera Compass" mode to overlay compass indicators over your real-world camera viewfinder. Video frames are rendered on-screen in real time and are NEVER recorded, photographed, stored, or transmitted.\n\n'
                  '• Sensors (Magnetometer, Accelerometer, Gyroscope):\n'
                  'Used to determine device orientation, magnetic heading, pitch, and roll for the spirit level. Sensor data stays strictly on-device.\n\n'
                  '• Vibration (VIBRATION):\n'
                  'Used to provide haptic feedback when reaching true level (0° tilt) or interacting with app controls.\n\n'
                  '• Internet Access (INTERNET & ACCESS_NETWORK_STATE):\n'
                  'Used to fetch map tiles (OpenStreetMap, Esri Satellite) and live weather reports (Open-Meteo API).',
              icon: Icons.vpn_key_outlined,
            ),

            _buildSection(
              title: '3. Third-Party Services',
              content:
                  'The App interfaces only with public services required for weather forecasts and map tiles:\n\n'
                  '• Open-Meteo API: For live meteorological data (temperature, wind, UV, humidity, precipitation probability). Approximate coordinates are sent solely to return local weather.\n'
                  '• OpenStreetMap & Esri World Imagery: For rendering map and satellite tiles.\n\n'
                  'The App does not use advertising SDKs, analytics trackers, or developer-operated cloud servers.',
              icon: Icons.cloud_queue_outlined,
            ),

            _buildSection(
              title: '4. Data Retention & Storage',
              content:
                  'All user preferences (such as selected Coordinate Format, Angle Unit, Theme Mode, and Vibration settings) are stored locally on your device via secure SharedPreferences. No user accounts or personal profiles exist, and no data is sent to cloud servers.',
              icon: Icons.storage_outlined,
            ),

            _buildSection(
              title: '5. Children\'s Privacy (COPPA & GDPR)',
              content:
                  'ProCompass complies with the Children\'s Online Privacy Protection Act (COPPA) and General Data Protection Regulation (GDPR). The App does not knowingly collect or solicit any information from children under 13 years of age (or under 16 in certain jurisdictions).',
              icon: Icons.child_care_outlined,
            ),

            _buildSection(
              title: '6. Your Rights & Permission Control',
              content:
                  'You retain complete control over your privacy. You may grant or revoke Location, Camera, or Sensor permissions at any time through your device\'s Android / iOS System Settings. Revoking permissions may disable the respective feature (e.g., camera overlay or live map location) while allowing other functions to operate.',
              icon: Icons.lock_outline,
            ),

            _buildSection(
              title: '7. Policy Changes',
              content:
                  'We may periodically update this Privacy Policy to reflect app enhancements or legal requirements. Any modifications will be posted within this page along with an updated effective date.',
              icon: Icons.update_outlined,
            ),

            _buildSection(
              title: '8. Contact Us',
              content:
                  'If you have any questions, suggestions, or concerns regarding this Privacy Policy or the security practices of ProCompass, please reach out to us at:\n\n'
                  '• Email: harshpatle1929@gmail.com\n'
                  '• Developer: ProCompass Team',
              icon: Icons.contact_mail_outlined,
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cyanAccent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.cyanAccent.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.verified_user,
                    color: AppColors.cyanAccent, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Privacy & Data Protection',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Ad-Free • Local-First Navigation & Sensors',
                      style: TextStyle(
                        color: AppColors.cyanAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.divider),
          const SizedBox(height: 8),
          const Text(
            'Effective Date: $lastUpdated',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 12,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String content,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider, width: 0.6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.cyanAccent, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13.5,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}
