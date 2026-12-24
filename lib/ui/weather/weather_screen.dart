import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../domain/model/weather_data.dart';
import '../../l10n/app_localizations.dart';
import 'weather_view_model.dart';
import 'daily_forecast_detail_screen.dart';
import 'city_search_screen.dart';

/// Live Weather screen matching reference design and fetching real weather data.
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<WeatherViewModel>();
      if (vm.weather == null) {
        vm.loadWeather();
      }
    });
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Consumer<WeatherViewModel>(
      builder: (context, vm, _) {
        if (vm.error != null && vm.weather == null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size: 56, color: AppColors.textMuted),
                  const SizedBox(height: 16),
                  Text(
                    l10n?.weatherUpdateError ?? vm.error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () => vm.loadWeather(forceRefresh: true),
                    icon: const Icon(Icons.refresh),
                    label: Text(l10n?.retry ?? 'Retry'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cyanAccent,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (vm.weather == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.cyanAccent),
          );
        }

        final w = vm.weather!;

        return ColoredBox(
          color: AppColors.darkNavy,
          child: RefreshIndicator(
            color: AppColors.cyanAccent,
            backgroundColor: AppColors.darkNavyCard,
            onRefresh: () => vm.refreshWeather(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),

                  if (vm.error != null) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.needleRed.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: AppColors.needleRed.withValues(alpha: 0.45)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.cloud_off,
                              size: 16, color: AppColors.needleRed),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n?.weatherUpdateError ?? vm.error!,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => vm.loadWeather(forceRefresh: true),
                            child: Text(
                              l10n?.retry ?? 'Retry',
                              style: const TextStyle(
                                  color: AppColors.cyanAccent, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  // ── City Header & Search Bar Button ─────────────────────
                  _buildCityHeader(context, vm, w),

                  const SizedBox(height: 16),

                  // ── Main weather card ──────────────────────────────────
                  _buildMainWeatherCard(w, l10n),

                  const SizedBox(height: 24),

                  // ── Details Grid ───────────────────────────────────────
                  Text(
                    l10n?.weatherDetails ?? 'DETAILS',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildDetailsGrid(w, l10n),

                  const SizedBox(height: 24),

                  // ── 24-Hour Forecast Chart ──────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n?.weather24HourForecast ?? '24-HOUR FORECAST',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        l10n?.weatherHourly ?? 'Hourly',
                        style: TextStyle(
                          color: AppColors.cyanAccent.withValues(alpha: 0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildHourlyChart(w),

                  const SizedBox(height: 16),

                  // ── Multi-Day Forecast ─────────────────────────────────
                  _buildForecastHeader(w.dailyForecasts.length, l10n),
                  const SizedBox(height: 8),
                  ...w.dailyForecasts.map((f) => _buildForecastRow(context, f, w.cityName)),

                  const SizedBox(height: 24),

                  // ── Sunrise & Sunset ───────────────────────────────────
                  Text(
                    l10n?.weatherSunriseSunset ?? 'Sunrise & Sunset',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildSunriseSunsetArc(w),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCityHeader(BuildContext context, WeatherViewModel vm, WeatherData w) {
    final l10n = AppLocalizations.of(context);
    final updatedStr = _formatLastUpdated(w.lastUpdated, l10n);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Row(
        children: [
          Icon(
            vm.isUsingLiveLocation ? Icons.my_location : Icons.location_on,
            color: AppColors.cyanAccent,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  w.cityName,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  vm.isUsingLiveLocation
                      ? (l10n?.weatherLiveGpsUpdated(updatedStr) ??
                          'Live GPS Location • Updated $updatedStr')
                      : (l10n?.weatherSelectedCityUpdated(updatedStr) ??
                          'Selected City • Updated $updatedStr'),
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textPrimary, size: 22),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CitySearchScreen()),
              );
            },
            tooltip: l10n?.searchCityTooltip ?? 'Search City',
          ),
        ],
      ),
    );
  }

  Widget _buildMainWeatherCard(WeatherData w, AppLocalizations? l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${w.temperature.round()}°',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 72,
                  fontWeight: FontWeight.w200,
                ),
              ),
              Text(
                _localizedCondition(w.condition, l10n),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${w.tempMin.round()}° / ${w.tempMax.round()}°   ${l10n?.weatherFeelsLikeInline(w.feelsLike.round()) ?? 'Feels like ${w.feelsLike.round()}°'}',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n?.weatherWindInline(w.windSpeed.toStringAsFixed(1)) ??
                    'Wind ${w.windSpeed.toStringAsFixed(1)} km/h',
                style: const TextStyle(
                  color: AppColors.cyanAccent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Icon(
            _getWeatherIcon(w.condition),
            size: 84,
            color: AppColors.brightBlue,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsGrid(WeatherData w, AppLocalizations? l10n) {
    return Column(
      children: [
        Row(
          children: [
            _detailCard(Icons.water_drop, '${w.humidity}', '%',
                l10n?.weatherHumidity ?? 'Humidity'),
            const SizedBox(width: 10),
            _detailCard(Icons.air, '${w.windSpeed.round()}', 'km/h',
                l10n?.weatherWindSpeed ?? 'Wind Speed'),
            const SizedBox(width: 10),
            _detailCard(Icons.speed, '${w.pressure.round()}', 'hPa',
                l10n?.weatherPressure ?? 'Pressure'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _detailCard(Icons.wb_sunny_outlined, w.uvIndex.toStringAsFixed(1),
                'UV', l10n?.weatherUvIndex ?? 'UV Index'),
            const SizedBox(width: 10),
            _detailCard(Icons.thermostat, '${w.feelsLike.round()}°', 'C',
                l10n?.weatherFeelsLike ?? 'Feels Like'),
            const SizedBox(width: 10),
            _detailCard(Icons.device_thermostat, '${w.tempMax.round()}°', 'C',
                l10n?.weatherDayMax ?? 'Day Max'),
          ],
        ),
      ],
    );
  }

  Widget _detailCard(IconData icon, String value, String unit, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.darkNavyCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider, width: 0.5),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 18, color: AppColors.cyanAccent),
                  const SizedBox(width: 4),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: value,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: ' $unit',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

  Widget _buildHourlyChart(WeatherData w) {
    if (w.hourlyForecasts.isEmpty) return const SizedBox.shrink();

    final displayHourly = w.hourlyForecasts.take(12).toList();
    final spots = displayHourly.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.temperature);
    }).toList();

    final temps = displayHourly.map((h) => h.temperature).toList();
    final minTemp = temps.reduce(math.min);
    final maxTemp = temps.reduce(math.max);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.darkNavyCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 150,
            child: LineChart(
              LineChartData(
                minY: (minTemp - 2).floorToDouble(),
                maxY: (maxTemp + 2).ceilToDouble(),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 2,
                      getTitlesWidget: (value, meta) {
                        final idx = value.toInt();
                        if (idx < 0 || idx >= displayHourly.length) {
                          return const SizedBox.shrink();
                        }
                        final h = displayHourly[idx].time;
                        final amPm = h.hour >= 12 ? 'PM' : 'AM';
                        final hour = h.hour > 12 ? h.hour - 12 : (h.hour == 0 ? 12 : h.hour);
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '$hour $amPm',
                            style: const TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 9,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: AppColors.cyanAccent,
                    barWidth: 2.5,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 3.5,
                          color: AppColors.cyanAccent,
                          strokeWidth: 1.5,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.cyanAccent.withValues(alpha: 0.08),
                    ),
                  ),
                ],
                lineTouchData: const LineTouchData(enabled: true),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Hourly icons + temps row
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: displayHourly.length,
              itemBuilder: (context, idx) {
                final h = displayHourly[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      Icon(
                        _getWeatherIcon(h.condition),
                        size: 18,
                        color: AppColors.cyanAccent,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${h.temperature.round()}°',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForecastHeader(int daysCount, AppLocalizations? l10n) {
    return Row(
      children: [
        Expanded(
          child: Text(
            l10n?.weatherDaysForecast(daysCount) ?? '$daysCount-Day Forecast',
            style: const TextStyle(
              color: AppColors.cyanAccent,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 40),
        Text(l10n?.weatherMin ?? 'Min',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        const SizedBox(width: 36),
        Text(l10n?.weatherMax ?? 'Max',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        const SizedBox(width: 24),
      ],
    );
  }

  Widget _buildForecastRow(BuildContext context, DailyForecast forecast, String cityName) {
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    final dayName = weekdays[forecast.date.weekday - 1];
    final monthName = months[forecast.date.month - 1];
    final dateStr = '$monthName ${forecast.date.day}';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DailyForecastDetailScreen(
              forecast: forecast,
              cityName: cityName,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.darkNavyCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.divider, width: 0.5),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateStr,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                    Text(
                      dayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                _getWeatherIcon(forecast.condition),
                size: 26,
                color: AppColors.brightBlue,
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 36,
                child: Text(
                  '${forecast.tempMin.round()}°',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 36,
                child: Text(
                  '${forecast.tempMax.round()}°',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildSunriseSunsetArc(WeatherData w) {
    return Container(
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColors.darkNavyCard,
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: CustomPaint(
        size: const Size(double.infinity, 190),
        painter: _SunArcPainter(
          sunrise: w.sunrise,
          sunset: w.sunset,
          currentTime: DateTime.now(),
        ),
      ),
    );
  }

  String _formatLastUpdated(DateTime dt, AppLocalizations? l10n) {
    final diff = DateTime.now().difference(dt);
    if (diff.inSeconds < 60) return l10n?.updatedJustNow ?? 'just now';
    if (diff.inMinutes < 60) {
      return l10n?.updatedMinutesAgo(diff.inMinutes) ?? '${diff.inMinutes}m ago';
    }
    return l10n?.updatedHoursAgo(diff.inHours) ?? '${diff.inHours}h ago';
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

/// Custom painter for the sunrise/sunset arc visualization.
class _SunArcPainter extends CustomPainter {
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime currentTime;

  _SunArcPainter({
    required this.sunrise,
    required this.sunset,
    required this.currentTime,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final baseY = size.height * 0.74;
    final arcRadius = math.min(size.width * 0.36, size.height * 0.54);

    final arcPaint = Paint()
      ..color = AppColors.textMuted.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const dashCount = 40;
    for (int i = 0; i < dashCount; i++) {
      final angle = math.pi + (math.pi * i / dashCount);
      final nextAngle = math.pi + (math.pi * (i + 0.5) / dashCount);
      canvas.drawLine(
        Offset(centerX + arcRadius * math.cos(angle),
            baseY + arcRadius * math.sin(angle)),
        Offset(centerX + arcRadius * math.cos(nextAngle),
            baseY + arcRadius * math.sin(nextAngle)),
        arcPaint,
      );
    }

    final totalDayMinutes = sunset.difference(sunrise).inMinutes;
    final currentMinutes = currentTime.difference(sunrise).inMinutes;
    final progress = totalDayMinutes > 0
        ? (currentMinutes / totalDayMinutes).clamp(0.0, 1.0)
        : 0.5;
    final sunAngle = math.pi + math.pi * progress;

    final sunX = centerX + arcRadius * math.cos(sunAngle);
    final sunY = baseY + arcRadius * math.sin(sunAngle);

    final sunPaint = Paint()..color = const Color(0xFFFFB300);
    canvas.drawCircle(Offset(sunX, sunY), 10, sunPaint);

    for (int i = 0; i < 8; i++) {
      final rayAngle = i * math.pi / 4;
      canvas.drawLine(
        Offset(sunX + 13 * math.cos(rayAngle), sunY + 13 * math.sin(rayAngle)),
        Offset(sunX + 17 * math.cos(rayAngle), sunY + 17 * math.sin(rayAngle)),
        Paint()
          ..color = const Color(0xFFFFB300)
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      );
    }

    final sunriseText = TextPainter(
      text: TextSpan(
        text: '↑ ${_formatTime(sunrise)}',
        style: const TextStyle(color: AppColors.textPrimary, fontSize: 12),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    sunriseText.paint(canvas, Offset(20, baseY + 10));

    final sunsetText = TextPainter(
      text: TextSpan(
        text: '↓ ${_formatTime(sunset)}',
        style: const TextStyle(color: AppColors.textPrimary, fontSize: 12),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    sunsetText.paint(canvas, Offset(size.width - sunsetText.width - 20, baseY + 10));
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final m = dt.minute.toString().padLeft(2, '0');
    final amPm = dt.hour >= 12 ? 'PM' : 'AM';
    return '${h.toString().padLeft(2, '0')}:$m $amPm';
  }

  @override
  bool shouldRepaint(covariant _SunArcPainter oldDelegate) {
    return oldDelegate.sunrise != sunrise ||
        oldDelegate.sunset != sunset ||
        oldDelegate.currentTime.minute != currentTime.minute;
  }
}
