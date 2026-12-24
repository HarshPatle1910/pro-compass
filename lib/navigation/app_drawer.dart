import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/app_actions.dart';
import '../components/rate_us_dialog.dart';
import '../data/settings/settings_repository.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

/// Navigation drawer – dark navy bg, cyan gradient header, scrollable sidebar.
class AppDrawer extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsRepository>();
    final activeLang = settings.appLanguage;
    final langLabel = activeLang.code.isEmpty
        ? (l10n?.systemDefault ?? 'System Default')
        : activeLang.nativeName;

    return Drawer(
      backgroundColor: AppColors.darkNavy,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────────────────
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.drawerHeaderStart,
                      AppColors.drawerHeaderEnd
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Compass app logo
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/app_logo.png',
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.explore,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      (l10n?.appTitle ?? 'ProCompass').toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      (l10n?.appTagline ?? 'Accurate & Digital').toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFFFFEB3B),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ── App options ──────────────────────────────────────
              _sectionLabel(l10n?.sectionToolsInfo ?? 'TOOLS & INFO'),
              _drawerItem(
                icon: Icons.language,
                label: l10n?.languageSetting ?? 'Language',
                trailing: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 110),
                  child: Text(
                    langLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.cyanAccent,
                      fontSize: 13,
                    ),
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  AppActions.showLanguageDialog(context, settings);
                },
              ),
              _drawerItem(
                icon: Icons.sensors,
                label: l10n?.sensorStatusItem ?? 'Sensor Status',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/sensors');
                },
              ),
              _drawerItem(
                icon: Icons.share,
                label: l10n?.shareWithFriends ?? 'Share with friends',
                onTap: () {
                  Navigator.pop(context);
                  AppActions.shareApp(context);
                },
              ),
              _drawerItem(
                icon: Icons.thumb_up_outlined,
                label: l10n?.rateUs ?? 'Rate Us',
                onTap: () {
                  Navigator.pop(context);
                  RateUsDialog.show(context);
                },
              ),
              _drawerItem(
                icon: Icons.help_outline,
                label: l10n?.customerSupport ?? 'Customer Support',
                onTap: () {
                  Navigator.pop(context);
                  AppActions.showCustomerSupportDialog(context);
                },
              ),
              _drawerItem(
                icon: Icons.security,
                label: l10n?.privacyPolicy ?? 'Privacy Policy',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/privacy-policy');
                },
              ),
              _drawerItem(
                icon: Icons.description_outlined,
                label: l10n?.termsConditions ?? 'Terms & Conditions',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/terms-conditions');
                },
              ),

              const SizedBox(height: 24),

              // ── Version Footer ───────────────────────────────────
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: AppColors.divider),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.info_outline,
                            size: 14, color: AppColors.textMuted),
                        SizedBox(width: 6),
                        Text(
                          'ProCompass v1.0.0',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String label,
    Color? iconColor,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading:
          Icon(icon, color: iconColor ?? AppColors.textSecondary, size: 22),
      title: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
      trailing: trailing ??
          const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 18),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      visualDensity: VisualDensity.compact,
    );
  }
}
