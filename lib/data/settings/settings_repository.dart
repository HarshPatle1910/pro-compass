import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'wakelock_service.dart';

/// Available coordinate formats matching the reference dialog.
enum CoordinateFormat {
  dd('DD', '31.35829 74.18703'),
  dms('DMS', '31°21\'36"N 74°11\'24"E'),
  ddm('DDM', '31°21.498\'N 74°11.22\'E'),
  utm('UTM', '31T 42296 34697'),
  mgrs('MGRS', '43RDQ 2296 6978');

  final String label;
  final String example;
  const CoordinateFormat(this.label, this.example);
}

/// Available angle unit formats.
enum AngleUnit {
  degree('Degree', 'deg'),
  radians('Radians', 'rad'),
  milliRadians('Milli Radians', 'mil'),
  gradians('Gradians', 'gon');

  final String label;
  final String abbreviation;
  const AngleUnit(this.label, this.abbreviation);
}

/// Available compass visualization modes.
enum CompassMode {
  camera('Camera'),
  digital('Digital'),
  standard('Standard'),
  telescope('Telescope'),
  night('Night'),
  satellite('Satellite'),
  map('Map');

  final String label;
  const CompassMode(this.label);
}

/// App theme mode.
enum AppThemeMode {
  dark,
  light,
  system,
}

/// Supported app languages (empty code = follow system locale).
class AppLanguage {
  final String code;
  final String nativeName;
  final String englishName;

  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.englishName,
  });

  static const List<AppLanguage> supported = [
    AppLanguage(code: '', nativeName: 'System Default', englishName: 'System Default'),
    AppLanguage(code: 'en', nativeName: 'English', englishName: 'English'),
    AppLanguage(code: 'hi', nativeName: 'हिन्दी', englishName: 'Hindi'),
    AppLanguage(code: 'de', nativeName: 'Deutsch', englishName: 'German'),
    AppLanguage(code: 'ta', nativeName: 'தமிழ்', englishName: 'Tamil'),
    AppLanguage(code: 'te', nativeName: 'తెలుగు', englishName: 'Telugu'),
    AppLanguage(code: 'pa', nativeName: 'ਪੰਜਾਬੀ', englishName: 'Punjabi'),
    AppLanguage(code: 'gu', nativeName: 'ગુજરાતી', englishName: 'Gujarati'),
    AppLanguage(code: 'ur', nativeName: 'اردو', englishName: 'Urdu'),
    AppLanguage(code: 'es', nativeName: 'Español', englishName: 'Spanish'),
    AppLanguage(code: 'fr', nativeName: 'Français', englishName: 'French'),
    AppLanguage(code: 'ar', nativeName: 'العربية', englishName: 'Arabic'),
    AppLanguage(code: 'mr', nativeName: 'मराठी', englishName: 'Marathi'),
  ];

  static AppLanguage fromCode(String code) {
    return supported.firstWhere(
      (lang) => lang.code == code,
      orElse: () => supported.first,
    );
  }
}

/// Persists and exposes user preferences with live formatting helpers.
class SettingsRepository extends ChangeNotifier {
  late SharedPreferences _prefs;

  // ── Defaults ──
  bool _keepScreenOn = false;
  bool _enableVibration = true;
  CoordinateFormat _coordinateFormat = CoordinateFormat.dms;
  AngleUnit _angleUnit = AngleUnit.degree;
  CompassMode _compassMode = CompassMode.standard;
  AppThemeMode _themeMode = AppThemeMode.dark;
  String _languageCode = '';

  bool get keepScreenOn => _keepScreenOn;
  bool get enableVibration => _enableVibration;
  CoordinateFormat get coordinateFormat => _coordinateFormat;
  AngleUnit get angleUnit => _angleUnit;
  CompassMode get compassMode => _compassMode;
  AppThemeMode get themeMode => _themeMode;
  String get languageCode => _languageCode;
  Locale? get locale => _languageCode.isEmpty ? null : Locale(_languageCode);
  AppLanguage get appLanguage => AppLanguage.fromCode(_languageCode);

  /// Initialize from shared preferences.
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _keepScreenOn = _prefs.getBool('keepScreenOn') ?? false;
    _enableVibration = _prefs.getBool('enableVibration') ?? true;
    final storedLang = _prefs.getString('languageCode') ?? '';
    _languageCode = AppLanguage.supported.any((l) => l.code == storedLang)
        ? storedLang
        : '';
    final coordIdx = (_prefs.getInt('coordinateFormat') ?? CoordinateFormat.dms.index)
        .clamp(0, CoordinateFormat.values.length - 1);
    _coordinateFormat = CoordinateFormat.values[coordIdx];
    final angleIdx = (_prefs.getInt('angleUnit') ?? AngleUnit.degree.index)
        .clamp(0, AngleUnit.values.length - 1);
    _angleUnit = AngleUnit.values[angleIdx];
    final modeIdx = (_prefs.getInt('compassMode') ?? CompassMode.standard.index)
        .clamp(0, CompassMode.values.length - 1);
    _compassMode = CompassMode.values[modeIdx];
    final themeIdx = (_prefs.getInt('themeMode') ?? AppThemeMode.dark.index)
        .clamp(0, AppThemeMode.values.length - 1);
    _themeMode = AppThemeMode.values[themeIdx];
    unawaited(WakelockService.setEnabled(_keepScreenOn));
    notifyListeners();
  }

  set keepScreenOn(bool value) {
    _keepScreenOn = value;
    _prefs.setBool('keepScreenOn', value);
    unawaited(WakelockService.setEnabled(value));
    notifyListeners();
  }

  set enableVibration(bool value) {
    _enableVibration = value;
    _prefs.setBool('enableVibration', value);
    notifyListeners();
  }

  set coordinateFormat(CoordinateFormat value) {
    _coordinateFormat = value;
    _prefs.setInt('coordinateFormat', value.index);
    notifyListeners();
  }

  set angleUnit(AngleUnit value) {
    _angleUnit = value;
    _prefs.setInt('angleUnit', value.index);
    notifyListeners();
  }

  set compassMode(CompassMode value) {
    _compassMode = value;
    _prefs.setInt('compassMode', value.index);
    notifyListeners();
  }

  set themeMode(AppThemeMode value) {
    _themeMode = value;
    _prefs.setInt('themeMode', value.index);
    notifyListeners();
  }

  set languageCode(String code) {
    final normalized =
        AppLanguage.supported.any((l) => l.code == code) ? code : '';
    _languageCode = normalized;
    _prefs.setString('languageCode', normalized);
    notifyListeners();
  }

  // ── Angle Formatting ────────────────────────────────────────────────

  /// Format numeric angle value according to selected AngleUnit.
  String formatAngleValue(double degrees, {int precision = 1}) {
    switch (_angleUnit) {
      case AngleUnit.degree:
        return degrees.toStringAsFixed(precision == 0 ? 0 : precision);
      case AngleUnit.radians:
        final rad = degrees * math.pi / 180;
        return rad.toStringAsFixed(2);
      case AngleUnit.milliRadians:
        final mil = degrees * math.pi / 180 * 1000;
        return mil.toStringAsFixed(0);
      case AngleUnit.gradians:
        final gon = degrees * 400 / 360;
        return gon.toStringAsFixed(precision == 0 ? 0 : precision);
    }
  }

  /// Returns unit abbreviation suffix (e.g. DEG, RAD, MIL, GON).
  String get angleUnitSuffix => _angleUnit.abbreviation;

  /// Full formatted angle with unit string (e.g. "189.0°", "3.30 rad", "3300 mil", "210.0 gon").
  String formatAngle(double degrees, {int precision = 1}) {
    switch (_angleUnit) {
      case AngleUnit.degree:
        return '${degrees.toStringAsFixed(precision)}°';
      case AngleUnit.radians:
        return '${(degrees * math.pi / 180).toStringAsFixed(2)} rad';
      case AngleUnit.milliRadians:
        return '${(degrees * math.pi / 180 * 1000).toStringAsFixed(0)} mil';
      case AngleUnit.gradians:
        return '${(degrees * 400 / 360).toStringAsFixed(1)} gon';
    }
  }

  // ── Coordinate Formatting ──────────────────────────────────────────

  /// Format latitude & longitude based on selected CoordinateFormat.
  String formatCoordinates(double lat, double lng) {
    switch (_coordinateFormat) {
      case CoordinateFormat.dd:
        final latDir = lat >= 0 ? 'N' : 'S';
        final lngDir = lng >= 0 ? 'E' : 'W';
        return '${lat.abs().toStringAsFixed(5)}° $latDir, ${lng.abs().toStringAsFixed(5)}° $lngDir';

      case CoordinateFormat.dms:
        return '${_toDms(lat, true)}, ${_toDms(lng, false)}';

      case CoordinateFormat.ddm:
        return '${_toDdm(lat, true)}, ${_toDdm(lng, false)}';

      case CoordinateFormat.utm:
        return _toUtm(lat, lng);

      case CoordinateFormat.mgrs:
        return _toMgrs(lat, lng);
    }
  }

  String _toDms(double degrees, bool isLat) {
    final d = degrees.isFinite ? degrees.abs() : 0.0;
    var deg = d.floor();
    final minFull = (d - deg) * 60;
    var min = minFull.floor();
    var sec = ((minFull - min) * 60).round();
    if (sec >= 60) {
      sec = 0;
      min += 1;
    }
    if (min >= 60) {
      min = 0;
      deg += 1;
    }
    final dir = isLat ? (degrees >= 0 ? 'N' : 'S') : (degrees >= 0 ? 'E' : 'W');
    return "$deg° $min' $sec\" $dir";
  }

  String _toDdm(double degrees, bool isLat) {
    final d = degrees.isFinite ? degrees.abs() : 0.0;
    var deg = d.floor();
    var minVal = (d - deg) * 60;
    if (double.parse(minVal.toStringAsFixed(3)) >= 60.0) {
      minVal = 0.0;
      deg += 1;
    }
    final min = minVal.toStringAsFixed(3);
    final dir = isLat ? (degrees >= 0 ? 'N' : 'S') : (degrees >= 0 ? 'E' : 'W');
    return "$deg° $min' $dir";
  }

  String _toUtm(double lat, double lng) {
    final zone = ((lng + 180) / 6).floor() + 1;
    const latZoneLetters = 'CDEFGHJKLMNPQRSTUVWX';
    final latIdx = ((lat + 80) / 8).floor().clamp(0, 19);
    final letter = latZoneLetters[latIdx];
    final easting = (((lng - ((zone - 1) * 6 - 180 + 3)) * 111320 * math.cos(lat * math.pi / 180)) + 500000)
        .clamp(100000, 999999)
        .round();
    final northing = (lat >= 0 ? lat * 110574 : (10000000 + lat * 110574)).round();
    return '$zone$letter $easting $northing';
  }

  String _toMgrs(double lat, double lng) {
    final zone = ((lng + 180) / 6).floor() + 1;
    const latZoneLetters = 'CDEFGHJKLMNPQRSTUVWX';
    final latIdx = ((lat + 80) / 8).floor().clamp(0, 19);
    final letter = latZoneLetters[latIdx];
    final easting = (((lng - ((zone - 1) * 6 - 180 + 3)) * 111320 * math.cos(lat * math.pi / 180)) + 500000)
        .clamp(100000, 999999)
        .round();
    final northing = (lat >= 0 ? lat * 110574 : (10000000 + lat * 110574)).round();
    const colLetters = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
    const rowLetters = 'ABCDEFGHJKLMNPQRSTUV';
    final col = colLetters[(easting ~/ 100000) % colLetters.length];
    final row = rowLetters[(northing ~/ 100000) % rowLetters.length];
    final e4 = (easting % 100000).toString().padLeft(5, '0').substring(0, 4);
    final n4 = (northing % 100000).toString().padLeft(5, '0').substring(0, 4);
    return '$zone$letter$col$row $e4 $n4';
  }
}
