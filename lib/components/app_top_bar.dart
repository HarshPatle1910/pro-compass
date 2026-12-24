import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

/// Custom top app bar matching the reference design:
/// hamburger menu (left) | title (center-left) | settings gear (right).
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onSettingsPressed;
  final bool showBackButton;

  const AppTopBar({
    super.key,
    required this.title,
    this.onMenuPressed,
    this.onSettingsPressed,
    this.showBackButton = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppBar(
      backgroundColor: AppColors.darkNavy,
      elevation: 0,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
              onPressed: onMenuPressed ?? () => Navigator.maybePop(context),
              tooltip: l10n?.backTooltip ?? 'Back',
            )
          : IconButton(
              icon: const Icon(Icons.menu, color: AppColors.textPrimary),
              onPressed: onMenuPressed ?? () => Scaffold.of(context).openDrawer(),
              tooltip: l10n?.menuTooltip ?? 'Menu',
            ),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: false,
      actions: [
        if (onSettingsPressed != null)
          IconButton(
            icon: const Icon(Icons.settings_outlined,
                color: AppColors.textPrimary),
            onPressed: onSettingsPressed,
            tooltip: l10n?.settingsTooltip ?? 'Settings',
          ),
      ],
    );
  }
}
