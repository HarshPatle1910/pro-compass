import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../components/app_top_bar.dart';
import '../../data/settings/settings_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Interactive, production-ready Terms & Conditions screen.
class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  static const String lastUpdated = 'December 24, 2026';
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Safety & Warnings',
    'Sensor Accuracy',
    'License & IP',
    'Liability & Warranty',
    'Third-Party Services',
  ];

  final List<_TermSection> _sections = const [
    _TermSection(
      id: '1',
      category: 'License & IP',
      title: '1. Acceptance of Terms',
      summary: 'By downloading or using ProCompass, you legally agree to these Terms.',
      content:
          'By downloading, installing, accessing, or utilizing the ProCompass mobile application ("the Application" or "the Service"), you enter into a legally binding agreement with the developer ("we", "us", or "our"). If you disagree with any portion of these Terms, you must discontinue use immediately and uninstall the Application from your device.',
      icon: Icons.gavel_rounded,
    ),
    _TermSection(
      id: '2',
      category: 'Safety & Warnings',
      title: '2. Critical Navigational Disclaimer & Safety Warning',
      summary: 'Recreational use only. NEVER use as sole navigation for life-critical survival.',
      content:
          'CRITICAL SAFETY NOTICE:\n'
          '• Recreational & Educational Purpose: ProCompass is engineered strictly for general informational, educational, and recreational orientation.\n'
          '• High-Risk Navigation Prohibition: You must NEVER rely on this digital application as your primary or sole navigational tool for marine navigation, aviation, high-altitude mountaineering, backcountry wilderness survival, or any emergency scenario where equipment failure or inaccurate heading could result in death, severe bodily injury, or catastrophic property loss.\n'
          '• Redundant Safety Gear: When embarking on remote outdoor expeditions, you are strongly advised to always carry a certified physical magnetic analog compass, current topographical physical paper maps, and a dedicated satellite rescue beacon.',
      icon: Icons.warning_amber_rounded,
      isWarning: true,
    ),
    _TermSection(
      id: '3',
      category: 'Sensor Accuracy',
      title: '3. Hardware Sensor Reliance & Magnetic Distortion',
      summary: 'Readings depend on device sensors and are subject to magnetic interference.',
      content:
          '• Hardware Dependency: The accuracy of compass headings, magnetic declination, pitch, roll, and inclinometer measurements is entirely governed by the hardware sensors (magnetometer, accelerometer, gyroscope) integrated into your device.\n'
          '• Magnetic Deviation: Metallic objects, smartphone protection cases with magnetic clasps, vehicle bodies, electric power lines, and speaker magnets will distort compass readings.\n'
          '• Recalibration Requirement: When inaccurate readings or the calibration alert occurs, the user is responsible for performing a smooth figure-8 motion away from metallic interference.',
      icon: Icons.sensors_rounded,
    ),
    _TermSection(
      id: '4',
      category: 'License & IP',
      title: '4. License Grant & Permitted Usage',
      summary: 'Personal, non-exclusive license granted. Reverse engineering is strictly prohibited.',
      content:
          '• Limited License: We grant you a revocable, non-exclusive, non-transferable, limited license to download, install, and execute the Application for your personal, non-commercial purposes on compatible mobile devices.\n'
          '• Restrictions: You agree not to (i) decompile, reverse engineer, disassemble, or attempt to derive source code; (ii) modify, adapt, or create derivative works; (iii) circumvent any security features; or (iv) rent, lease, or sub-license the Application.',
      icon: Icons.verified_user_outlined,
    ),
    _TermSection(
      id: '5',
      category: 'Third-Party Services',
      title: '5. Third-Party Mapping & Meteorological Services',
      summary: 'Map tiles and weather forecasts are powered by public external services.',
      content:
          '• Map Data: Map tiles and satellite imagery are delivered via OpenStreetMap contributors and Esri World Imagery. We do not guarantee uninterrupted availability or geographic accuracy of third-party map layers.\n'
          '• Live Weather: Meteorological reports are fetched via the Open-Meteo REST API. Forecasts are model-based approximations and should not be relied upon as official storm warnings or severe aviation advisories.',
      icon: Icons.cloud_outlined,
    ),
    _TermSection(
      id: '6',
      category: 'Liability & Warranty',
      title: '6. Disclaimer of Warranties ("AS IS")',
      summary: 'The application is provided without warranties of any kind.',
      content:
          'PROCOMPASS IS PROVIDED ON AN "AS IS" AND "AS AVAILABLE" BASIS, WITHOUT WARRANTIES OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, OR FREEDOM FROM SENSOR ERROR, DRIFT, OR INTERRUPTIONS.',
      icon: Icons.shield_outlined,
    ),
    _TermSection(
      id: '7',
      category: 'Liability & Warranty',
      title: '7. Limitation of Liability',
      summary: 'Developer liability is limited to the maximum extent permitted by law.',
      content:
          'TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, THE DEVELOPERS AND DISTRIBUTORS SHALL NOT BE HELD LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, OR CONSEQUENTIAL DAMAGES RESULTING FROM NAVIGATION ERRORS, SENSOR DRIFT, PROPERTY DAMAGE, PERSONAL INJURY, OR LOSS OF DATA ARISING FROM THE USE OF OR INABILITY TO USE PROCOMPASS.',
      icon: Icons.account_balance_outlined,
    ),
    _TermSection(
      id: '8',
      category: 'Sensor Accuracy',
      title: '8. Device Battery, Heat & Performance',
      summary: 'Continuous GPS, camera viewfinder, and high-frequency sensors consume power.',
      content:
          'Continuous operation of high-precision GPS positioning, live camera overlays, and active screen backlighting will increase battery consumption and device temperature. Users should monitor battery levels when navigating in remote areas.',
      icon: Icons.battery_charging_full_rounded,
    ),
    _TermSection(
      id: '9',
      category: 'License & IP',
      title: '9. Updates, Modifications & Termination',
      summary: 'Terms may be updated periodically to reflect new features.',
      content:
          'We reserve the right to modify or replace these Terms at any time. We will indicate the "Effective Date" at the top of this document. Continued use of ProCompass following changes constitutes acceptance of the updated Terms.',
      icon: Icons.update_rounded,
    ),
    _TermSection(
      id: '10',
      category: 'License & IP',
      title: '10. Contact & Legal Inquiries',
      summary: 'Reach out to our legal and support team for questions.',
      content:
          'If you have questions or require clarification regarding these Terms and Conditions, please contact us:\n\n'
          '• Support & Legal Email: harshpatle1929@gmail.com\n'
          '• Developer: ProCompass Development Team',
      icon: Icons.mail_outline_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? _sections
        : _sections.where((s) => s.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppTopBar(
        title: AppLocalizations.of(context)?.titleTermsConditions ??
            'Terms & Conditions',
        showBackButton: true,
        onMenuPressed: () => Navigator.pop(context),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero Header Banner
                  _buildHeaderCard(),
                  const SizedBox(height: 16),

                  // Category Filter Chips
                  _buildCategoryBar(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Sections list
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final section = filtered[index];
                  return _buildSectionCard(section);
                },
                childCount: filtered.length,
              ),
            ),
          ),

          // Footer info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: _buildFooterAgreementCard(),
            ),
          ),
        ],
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
        border: Border.all(color: AppColors.cyanAccent.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyanAccent.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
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
                child: const Icon(Icons.description_rounded,
                    color: AppColors.cyanAccent, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Terms of Service',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'User License & Navigational Guidelines',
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
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Effective: $lastUpdated',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
              Text(
                'Version: 1.0.0 (Global)',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBar() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final isSelected = cat == _selectedCategory;
          return ChoiceChip(
            label: Text(
              cat,
              style: TextStyle(
                color: isSelected ? Colors.black : AppColors.textSecondary,
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            selected: isSelected,
            selectedColor: AppColors.cyanAccent,
            backgroundColor: AppColors.darkNavyCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isSelected
                    ? AppColors.cyanAccent
                    : AppColors.divider.withValues(alpha: 0.8),
              ),
            ),
            onSelected: (selected) {
              if (selected) {
                if (context.read<SettingsRepository>().enableVibration) {
                  HapticFeedback.selectionClick();
                }
                setState(() => _selectedCategory = cat);
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildSectionCard(_TermSection section) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: section.isWarning
            ? AppColors.warningAmber.withValues(alpha: 0.08)
            : AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: section.isWarning
              ? AppColors.warningAmber.withValues(alpha: 0.55)
              : AppColors.divider,
          width: section.isWarning ? 1.2 : 0.6,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                section.icon,
                color: section.isWarning
                    ? AppColors.warningAmber
                    : AppColors.cyanAccent,
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.title,
                      style: TextStyle(
                        color: section.isWarning
                            ? AppColors.warningAmber
                            : AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      section.summary,
                      style: TextStyle(
                        color: section.isWarning
                            ? AppColors.warningAmber.withValues(alpha: 0.85)
                            : AppColors.cyanAccent.withValues(alpha: 0.9),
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
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: 12),
          Text(
            section.content,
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

  Widget _buildFooterAgreementCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          const Icon(Icons.check_circle_outline_rounded,
              color: AppColors.sensorExcellent, size: 28),
          const SizedBox(height: 10),
          const Text(
            'Navigating Responsibly',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'ProCompass is built to deliver precision and safety for your outdoor adventures. Stay prepared, calibrate regularly, and always carry backup gear.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (context.read<SettingsRepository>().enableVibration) {
                  HapticFeedback.lightImpact();
                }
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.cyanAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 0,
              ),
              child: const Text(
                'I UNDERSTAND & AGREE',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TermSection {
  final String id;
  final String category;
  final String title;
  final String summary;
  final String content;
  final IconData icon;
  final bool isWarning;

  const _TermSection({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    required this.content,
    required this.icon,
    this.isWarning = false,
  });
}
