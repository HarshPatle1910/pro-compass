import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../data/settings/settings_repository.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

/// Shared utility actions for drawer and settings items.
class AppActions {
  AppActions._();

  static const String supportEmail = 'harshpatle1929@gmail.com';

  /// Shares a brief description of ProCompass with error feedback.
  static Future<void> shareApp(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    try {
      await Share.share(
        l10n?.shareAppText ??
            'Check out ProCompass — a digital compass, dual-axis spirit level, live weather forecast, and GPS coordinate finder.',
        subject: l10n?.appTitle ?? 'ProCompass',
      );
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.unableToShare ?? 'Unable to open share menu right now.',
            ),
            backgroundColor: AppColors.darkNavyCard,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  /// Displays a scrollable language picker for all supported locales.
  static Future<void> showLanguageDialog(
    BuildContext context,
    SettingsRepository settings,
  ) {
    final l10n = AppLocalizations.of(context);
    return showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkNavyCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.language, color: AppColors.cyanAccent, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n?.languageSetting ?? 'Language',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 380),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: AppLanguage.supported.length,
              itemBuilder: (_, index) {
                final lang = AppLanguage.supported[index];
                final isSelected = lang.code == settings.languageCode;
                final isDefault = lang.code.isEmpty;
                final title = isDefault
                    ? (l10n?.systemDefault ?? lang.nativeName)
                    : lang.nativeName;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  dense: true,
                  leading: Icon(
                    isSelected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color:
                        isSelected ? AppColors.cyanAccent : AppColors.textMuted,
                    size: 20,
                  ),
                  title: Text(
                    title,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.cyanAccent
                          : AppColors.textPrimary,
                      fontSize: 14.5,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                  subtitle: (!isDefault && lang.englishName != lang.nativeName)
                      ? Text(
                          lang.englishName,
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11.5,
                          ),
                        )
                      : null,
                  onTap: () {
                    settings.languageCode = lang.code;
                    Navigator.pop(ctx);
                  },
                );
              },
            ),
          ),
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
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                l10n?.close ?? 'CLOSE',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Shows a dialog with support contact information and copy-to-clipboard action.
  static Future<void> showCustomerSupportDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkNavyCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.help_outline,
                color: AppColors.cyanAccent, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n?.customerSupport ?? 'Customer Support',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n?.supportDialogDesc ??
                  'Need help with ProCompass, sensor calibration, or have feedback? Contact us at:',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.darkNavy,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.divider),
              ),
              child: const SelectableText(
                supportEmail,
                style: TextStyle(
                  color: AppColors.cyanAccent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n?.close ?? 'CLOSE',
              style: const TextStyle(color: AppColors.textMuted),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              await Clipboard.setData(const ClipboardData(text: supportEmail));
              if (ctx.mounted) {
                Navigator.pop(ctx);
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      l10n?.supportEmailCopied ??
                          'Support email copied to clipboard.',
                    ),
                    backgroundColor: AppColors.darkNavyCard,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.copy, size: 16),
            label: Text(l10n?.copyEmail ?? 'COPY EMAIL'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cyanAccent,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
