import 'package:flutter/material.dart';
import '../../domain/model/weather_data.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Screen displaying detailed forecast metrics for a selected day.
class DailyForecastDetailScreen extends StatelessWidget {
  final DailyForecast forecast;
  final String cityName;

  const DailyForecastDetailScreen({
    super.key,
    required this.forecast,
    required this.cityName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    final dayName = weekdays[forecast.date.weekday - 1];
    final monthName = months[forecast.date.month - 1];
    final dateStr = '$dayName, $monthName ${forecast.date.day}';

    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      appBar: AppBar(
        backgroundColor: AppColors.darkNavy,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          dayName,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header Card ─────────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.darkNavyCard,
                      AppColors.darkNavySurface,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cyanAccent.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cityName,
                              style: const TextStyle(
                                color: AppColors.cyanAccent,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              dateStr,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        Icon(
                          _getWeatherIcon(forecast.condition),
                          size: 48,
                          color: AppColors.brightBlue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Text(
                          '${forecast.tempMax.round()}°',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 48,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _localizedCondition(forecast.condition, l10n),
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              l10n?.lowTempLabel(forecast.tempMin.round()) ??
                                  'Low: ${forecast.tempMin.round()}°',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Text(
                l10n?.forecastMetrics ?? 'FORECAST METRICS',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),

              // ── Metric Grid ──────────────────────────────────────────
              Row(
                children: [
                  _metricTile(
                    Icons.wb_sunny_outlined,
                    forecast.uvIndexMax.toStringAsFixed(1),
                    l10n?.maxUvIndex ?? 'Max UV Index',
                    _uvLabel(forecast.uvIndexMax, l10n),
                  ),
                  const SizedBox(width: 12),
                  _metricTile(
                    Icons.air,
                    '${forecast.windSpeedMax.round()} km/h',
                    l10n?.maxWindSpeed ?? 'Max Wind Speed',
                    l10n?.peakGusts ?? 'Peak gusts',
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  _metricTile(
                    Icons.water_drop_outlined,
                    '${forecast.precipitationProbability}%',
                    l10n?.precipitationRisk ?? 'Precipitation Risk',
                    forecast.precipitationProbability > 40
                        ? (l10n?.rainExpected ?? 'Rain expected')
                        : (l10n?.lowChance ?? 'Low chance'),
                  ),
                  const SizedBox(width: 12),
                  _metricTile(
                    Icons.thermostat,
                    '${(forecast.tempMax - forecast.tempMin).round()}°',
                    l10n?.tempRange ?? 'Temp Range',
                    l10n?.dayNightDelta ?? 'Day / Night Delta',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ── Outdoor Tip Card ──────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.darkNavyCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider, width: 0.5),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.tips_and_updates_outlined,
                        color: AppColors.warningAmber, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _getRecommendation(forecast, l10n),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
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

  Widget _metricTile(IconData icon, String value, String title, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.darkNavyCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.cyanAccent, size: 22),
            const SizedBox(height: 12),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _localizedCondition(String condition, AppLocalizations? l10n) {
    return switch (condition.toLowerCase()) {
      'clear' => l10n?.conditionClear ?? condition,
      'clouds' => l10n?.conditionClouds ?? condition,
      'fog' => l10n?.conditionFog ?? condition,
      'drizzle' => l10n?.conditionDrizzle ?? condition,
      'rain' => l10n?.conditionRain ?? condition,
      'snow' => l10n?.conditionSnow ?? condition,
      'thunderstorm' => l10n?.conditionThunderstorm ?? condition,
      _ => condition,
    };
  }

  String _uvLabel(double uv, AppLocalizations? l10n) {
    if (uv < 3) return l10n?.uvLow ?? 'Low';
    if (uv < 6) return l10n?.uvModerate ?? 'Moderate';
    if (uv < 8) return l10n?.uvHigh ?? 'High';
    return l10n?.uvVeryHigh ?? 'Very High';
  }

  String _getRecommendation(DailyForecast f, AppLocalizations? l10n) {
    if (f.condition.contains('Rain') || f.condition.contains('Thunderstorm')) {
      return l10n?.tipRain ??
          'Carry an umbrella. Rain or showers expected during the day.';
    }
    if (f.uvIndexMax > 6) {
      return l10n?.tipUv ??
          'High UV exposure expected. Wear sunscreen and sunglasses when outdoors.';
    }
    if (f.tempMax > 32) {
      return l10n?.tipHot ??
          'Hot weather expected. Stay hydrated and avoid long direct sun exposure.';
    }
    return l10n?.tipFair ??
        'Fair weather conditions for outdoor navigation and compass calibration.';
  }

  IconData _getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;
      case 'clouds':
        return Icons.cloud;
      case 'rain':
        return Icons.grain;
      case 'snow':
        return Icons.ac_unit;
      case 'thunderstorm':
        return Icons.flash_on;
      case 'fog':
      case 'drizzle':
        return Icons.cloud_queue;
      default:
        return Icons.cloud;
    }
  }
}
