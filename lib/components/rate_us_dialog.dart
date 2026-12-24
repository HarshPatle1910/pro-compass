import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../data/settings/settings_repository.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

/// Floating screen card / modal dialog for Rate Us experience.
class RateUsDialog extends StatefulWidget {
  const RateUsDialog({super.key});

  /// Displays the floating Rate Us card.
  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      builder: (ctx) => const RateUsDialog(),
    );
  }

  @override
  State<RateUsDialog> createState() => _RateUsDialogState();
}

class _RateUsDialogState extends State<RateUsDialog> {
  int _selectedRating = 5;
  final TextEditingController _feedbackController = TextEditingController();
  final Set<String> _selectedChips = {};
  bool _isSubmitted = false;

  final List<String> _feedbackOptions = [
    '🧭 High Accuracy',
    '✨ Smooth UI',
    '🗺️ Great Maps',
    '🎯 Spirit Level',
    '⛅ Live Weather',
    '📷 Camera Compass',
  ];

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  String _getRatingTitle(AppLocalizations? l10n) {
    switch (_selectedRating) {
      case 5:
        return l10n?.rateTitle5 ?? 'We Love You Too! ⭐';
      case 4:
        return l10n?.rateTitle4 ?? 'Awesome Experience! ✨';
      case 3:
        return l10n?.rateTitle3 ?? 'Good! How Can We Improve? 💡';
      default:
        return l10n?.rateTitleLow ?? 'Help Us Improve! 🛠️';
    }
  }

  String _getRatingSubtitle(AppLocalizations? l10n) {
    if (_selectedRating >= 4) {
      return l10n?.rateSubtitleHigh ??
          'Thank you for using ProCompass! Let us know what features you enjoy most.';
    }
    return l10n?.rateSubtitleLow ??
        'We value your honest feedback. Tell us what we can do better in future updates.';
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: AppColors.darkNavyCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.cyanAccent.withValues(alpha: 0.35),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: AppColors.cyanAccent.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
              child: _isSubmitted ? _buildSuccessView() : _buildRatingForm(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRatingForm() {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top Icon badge
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.warningAmber.withValues(alpha: 0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.darkNavy,
                border: Border.all(
                  color: AppColors.warningAmber.withValues(alpha: 0.6),
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.star_rounded,
                color: AppColors.warningAmber,
                size: 34,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Title
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            _getRatingTitle(l10n),
            key: ValueKey<int>(_selectedRating),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 6),

        // Subtitle
        Text(
          _getRatingSubtitle(l10n),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 18),

        // 5 Star Rating Row
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.darkNavy.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starIndex = index + 1;
              final isFilled = starIndex <= _selectedRating;
              return GestureDetector(
                onTap: () {
                  if (context.read<SettingsRepository>().enableVibration) {
                    HapticFeedback.selectionClick();
                  }
                  setState(() => _selectedRating = starIndex);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: AnimatedScale(
                    scale: isFilled ? 1.15 : 1.0,
                    duration: const Duration(milliseconds: 180),
                    child: Icon(
                      isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
                      color: isFilled
                          ? AppColors.warningAmber
                          : AppColors.textMuted.withValues(alpha: 0.6),
                      size: 36,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 16),

        // Feature chips
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            _selectedRating >= 4
                ? (l10n?.rateWhatLiked ?? 'What did you like most?')
                : (l10n?.rateWhatImprove ?? 'What can we improve?'),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _feedbackOptions.map((opt) {
            final isSelected = _selectedChips.contains(opt);
            return FilterChip(
              label: Text(
                opt,
                style: TextStyle(
                  color: isSelected ? Colors.black : AppColors.textSecondary,
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              selected: isSelected,
              selectedColor: AppColors.cyanAccent,
              backgroundColor: AppColors.darkNavy,
              checkmarkColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.cyanAccent
                      : AppColors.divider,
                ),
              ),
              onSelected: (selected) {
                if (context.read<SettingsRepository>().enableVibration) {
                  HapticFeedback.lightImpact();
                }
                setState(() {
                  if (selected) {
                    _selectedChips.add(opt);
                  } else {
                    _selectedChips.remove(opt);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 14),

        // Optional Comments input
        TextField(
          controller: _feedbackController,
          maxLines: 2,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 13),
          decoration: InputDecoration(
            hintText: l10n?.rateCommentHint ?? 'Any extra thoughts? (Optional)',
            hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            filled: true,
            fillColor: AppColors.darkNavy,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.cyanAccent),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Submit Buttons
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (context.read<SettingsRepository>().enableVibration) {
                HapticFeedback.mediumImpact();
              }
              setState(() => _isSubmitted = true);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _selectedRating >= 4
                  ? AppColors.warningAmber
                  : AppColors.cyanAccent,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _selectedRating >= 4 ? Icons.rate_review_rounded : Icons.send_rounded,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  _selectedRating >= 4
                      ? (l10n?.rateSubmitRating ?? 'SUBMIT RATING')
                      : (l10n?.rateSubmitFeedback ?? 'SUBMIT FEEDBACK'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Dismiss button
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            l10n?.rateMaybeLater ?? 'Maybe Later',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessView() {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.sensorExcellent.withValues(alpha: 0.15),
            border: Border.all(color: AppColors.sensorExcellent, width: 2),
          ),
          child: const Icon(
            Icons.check_rounded,
            color: AppColors.sensorExcellent,
            size: 36,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n?.rateThankYou ?? 'Thank You!',
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n?.rateThankYouBody ??
              'Thank you for sharing your feedback. We appreciate you using ProCompass!',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cyanAccent,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: Text(
              l10n?.continueAction ?? 'CONTINUE',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }
}
