import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/model/weather_data.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import 'weather_view_model.dart';

/// Screen for searching and selecting cities or using current GPS location.
class CitySearchScreen extends StatefulWidget {
  const CitySearchScreen({super.key});

  @override
  State<CitySearchScreen> createState() => _CitySearchScreenState();
}

class _CitySearchScreenState extends State<CitySearchScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  Timer? _debounce;
  List<CitySearchResult> _results = [];
  bool _isSearching = false;
  String? _searchError;
  int _searchRequestId = 0;

  static const List<CitySearchResult> _popularCities = [
    CitySearchResult(
        name: 'London',
        region: 'England',
        country: 'United Kingdom',
        latitude: 51.5074,
        longitude: -0.1278),
    CitySearchResult(
        name: 'New York',
        region: 'New York',
        country: 'United States',
        latitude: 40.7128,
        longitude: -74.0060),
    CitySearchResult(
        name: 'Tokyo',
        region: 'Tokyo',
        country: 'Japan',
        latitude: 35.6762,
        longitude: 139.6503),
    CitySearchResult(
        name: 'Paris',
        region: 'Île-de-France',
        country: 'France',
        latitude: 48.8566,
        longitude: 2.3522),
    CitySearchResult(
        name: 'Dubai',
        region: 'Dubai',
        country: 'United Arab Emirates',
        latitude: 25.2048,
        longitude: 55.2708),
    CitySearchResult(
        name: 'Mumbai',
        region: 'Maharashtra',
        country: 'India',
        latitude: 19.0760,
        longitude: 72.8777),
    CitySearchResult(
        name: 'Sydney',
        region: 'New South Wales',
        country: 'Australia',
        latitude: -33.8688,
        longitude: 151.2093),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      _searchRequestId++;
      setState(() {
        _results = [];
        _isSearching = false;
        _searchError = null;
      });
      return;
    }

    setState(() {
      _searchError = null;
    });

    final requestId = ++_searchRequestId;
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      if (!mounted || requestId != _searchRequestId) return;
      setState(() {
        _isSearching = true;
        _searchError = null;
      });
      try {
        final vm = context.read<WeatherViewModel>();
        final searchRes = await vm.searchCities(trimmed);
        if (mounted && requestId == _searchRequestId) {
          setState(() {
            _results = searchRes;
            _isSearching = false;
          });
        }
      } catch (_) {
        if (mounted && requestId == _searchRequestId) {
          setState(() {
            _results = [];
            _isSearching = false;
            _searchError =
                'Unable to search cities. Check your internet connection.';
          });
        }
      }
    });
  }

  void _selectCity(CitySearchResult city) {
    context.read<WeatherViewModel>().selectCity(city);
    Navigator.pop(context);
  }

  void _useCurrentLocation() {
    context.read<WeatherViewModel>().useLiveLocation();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<WeatherViewModel>();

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
          l10n?.selectLocationTitle ?? 'Select Location',
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Search Field ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: _searchCtrl,
                autofocus: true,
                onChanged: _onSearchChanged,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: l10n?.searchCityHint ?? 'Search city or area…',
                  hintStyle: const TextStyle(color: AppColors.textMuted),
                  prefixIcon: const Icon(Icons.search, color: AppColors.cyanAccent),
                  suffixIcon: _searchCtrl.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: AppColors.textMuted),
                          onPressed: () {
                            _searchCtrl.clear();
                            _onSearchChanged('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.darkNavyCard,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.divider),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.divider),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.cyanAccent),
                  ),
                ),
              ),
            ),

            // ── Use Current Location Option ─────────────────────────────
            ListTile(
              onTap: _useCurrentLocation,
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.cyanAccent.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.my_location, color: AppColors.cyanAccent, size: 20),
              ),
              title: Text(
                l10n?.useCurrentLocation ?? 'Use Current Location',
                style: const TextStyle(
                  color: AppColors.cyanAccent,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              subtitle: Text(
                l10n?.gpsTrackingSubtitle ?? 'GPS real-time automatic tracking',
                style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
              ),
              trailing: vm.isUsingLiveLocation
                  ? const Icon(Icons.check_circle, color: AppColors.cyanAccent)
                  : null,
            ),

            const Divider(color: AppColors.divider, indent: 16, endIndent: 16),

            // ── Search Results or Popular Cities ───────────────────────
            Expanded(
              child: _isSearching
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.cyanAccent),
                    )
                  : _searchError != null
                      ? _buildErrorView()
                      : _searchCtrl.text.trim().isNotEmpty
                          ? _buildResultsList()
                          : _buildPopularCities(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView() {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 44, color: AppColors.textMuted),
            const SizedBox(height: 12),
            Text(
              l10n?.citySearchError ?? _searchError!,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => _onSearchChanged(_searchCtrl.text),
              icon: const Icon(Icons.refresh, size: 18),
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

  Widget _buildResultsList() {
    final l10n = AppLocalizations.of(context);
    if (_results.isEmpty) {
      return Center(
        child: Text(
          l10n?.noMatchingCities ?? 'No matching cities found.',
          style: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        ),
      );
    }

    return ListView.builder(
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final city = _results[index];
        return ListTile(
          leading: const Icon(Icons.location_city, color: AppColors.textSecondary),
          title: Text(
            city.name,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          subtitle: Text(
            city.displayName,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
          onTap: () => _selectCity(city),
        );
      },
    );
  }

  Widget _buildPopularCities() {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        Text(
          l10n?.popularCities ?? 'POPULAR CITIES',
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _popularCities.map((city) {
            return InkWell(
              onTap: () => _selectCity(city),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.darkNavyCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.place, size: 14, color: AppColors.cyanAccent),
                    const SizedBox(width: 6),
                    Text(
                      city.name,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
