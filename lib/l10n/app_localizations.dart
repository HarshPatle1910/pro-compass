import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('gu'),
    Locale('hi'),
    Locale('mr'),
    Locale('pa'),
    Locale('ta'),
    Locale('te'),
    Locale('ur'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'ProCompass'**
  String get appTitle;

  /// Brand subtitle shown on splash and drawer
  ///
  /// In en, this message translates to:
  /// **'Accurate & Digital'**
  String get appTagline;

  /// No description provided for @navCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get navCompass;

  /// No description provided for @navLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get navLevel;

  /// No description provided for @navWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get navWeather;

  /// No description provided for @navLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get navLocation;

  /// No description provided for @titleSmartCompass.
  ///
  /// In en, this message translates to:
  /// **'Smart Compass'**
  String get titleSmartCompass;

  /// No description provided for @titleLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get titleLevel;

  /// No description provided for @titleLiveWeather.
  ///
  /// In en, this message translates to:
  /// **'Live Weather'**
  String get titleLiveWeather;

  /// No description provided for @titleLiveLocation.
  ///
  /// In en, this message translates to:
  /// **'Live Location'**
  String get titleLiveLocation;

  /// No description provided for @titleSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get titleSettings;

  /// No description provided for @titleSensorStatus.
  ///
  /// In en, this message translates to:
  /// **'Sensor Status'**
  String get titleSensorStatus;

  /// No description provided for @titlePrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get titlePrivacyPolicy;

  /// No description provided for @titleTermsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get titleTermsConditions;

  /// No description provided for @menuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTooltip;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backTooltip;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'CLOSE'**
  String get close;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @modeCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get modeCamera;

  /// No description provided for @modeDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get modeDigital;

  /// No description provided for @modeStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get modeStandard;

  /// No description provided for @modeTelescope.
  ///
  /// In en, this message translates to:
  /// **'Telescope'**
  String get modeTelescope;

  /// No description provided for @modeNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get modeNight;

  /// No description provided for @modeSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get modeSatellite;

  /// No description provided for @modeMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get modeMap;

  /// No description provided for @strengthLabel.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH'**
  String get strengthLabel;

  /// No description provided for @accuracyHigh.
  ///
  /// In en, this message translates to:
  /// **'High Accuracy'**
  String get accuracyHigh;

  /// No description provided for @accuracyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium Accuracy'**
  String get accuracyMedium;

  /// No description provided for @accuracyLow.
  ///
  /// In en, this message translates to:
  /// **'Low Accuracy'**
  String get accuracyLow;

  /// No description provided for @accuracyUnreliable.
  ///
  /// In en, this message translates to:
  /// **'Unreliable'**
  String get accuracyUnreliable;

  /// No description provided for @calibrationBanner.
  ///
  /// In en, this message translates to:
  /// **'Low accuracy — move device in a figure-8 to calibrate.'**
  String get calibrationBanner;

  /// No description provided for @waitingForGps.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS…'**
  String get waitingForGps;

  /// No description provided for @locating.
  ///
  /// In en, this message translates to:
  /// **'Locating…'**
  String get locating;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get locationPermissionDenied;

  /// No description provided for @locationServicesDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services disabled'**
  String get locationServicesDisabled;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable'**
  String get locationUnavailable;

  /// No description provided for @enableLocationToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Enable location permission to refresh GPS coordinates.'**
  String get enableLocationToRefresh;

  /// No description provided for @acquiringGpsFix.
  ///
  /// In en, this message translates to:
  /// **'Acquiring GPS location fix…'**
  String get acquiringGpsFix;

  /// No description provided for @locationPermissionCenterMap.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to center map.'**
  String get locationPermissionCenterMap;

  /// No description provided for @unableToAcquireGps.
  ///
  /// In en, this message translates to:
  /// **'Unable to acquire GPS fix right now.'**
  String get unableToAcquireGps;

  /// No description provided for @tiltHoldMoreLevel.
  ///
  /// In en, this message translates to:
  /// **'Hold device more level for accuracy.'**
  String get tiltHoldMoreLevel;

  /// No description provided for @tiltTooTilted.
  ///
  /// In en, this message translates to:
  /// **'Device is too tilted — hold it flat!'**
  String get tiltTooTilted;

  /// No description provided for @tiltAwayFromYou.
  ///
  /// In en, this message translates to:
  /// **'Tilt top of device away from you'**
  String get tiltAwayFromYou;

  /// No description provided for @tiltTowardYou.
  ///
  /// In en, this message translates to:
  /// **'Tilt top of device toward you'**
  String get tiltTowardYou;

  /// No description provided for @tiltRightDown.
  ///
  /// In en, this message translates to:
  /// **'Tilt device right side down'**
  String get tiltRightDown;

  /// No description provided for @tiltLeftDown.
  ///
  /// In en, this message translates to:
  /// **'Tilt device left side down'**
  String get tiltLeftDown;

  /// No description provided for @tiltSlightSuffix.
  ///
  /// In en, this message translates to:
  /// **' — slight tilt may affect accuracy.'**
  String get tiltSlightSuffix;

  /// No description provided for @tiltLargeSuffix.
  ///
  /// In en, this message translates to:
  /// **' — tilt is too large!'**
  String get tiltLargeSuffix;

  /// No description provided for @startingCamera.
  ///
  /// In en, this message translates to:
  /// **'Starting camera...'**
  String get startingCamera;

  /// No description provided for @cameraPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Camera Permission Required'**
  String get cameraPermissionRequired;

  /// No description provided for @cameraPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'To view the live compass overlay on your surroundings, please grant camera access.'**
  String get cameraPermissionDesc;

  /// No description provided for @grantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get grantPermission;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera preview unavailable'**
  String get cameraUnavailable;

  /// No description provided for @perfectlyLevel.
  ///
  /// In en, this message translates to:
  /// **'Perfectly Level!'**
  String get perfectlyLevel;

  /// No description provided for @pitchLabel.
  ///
  /// In en, this message translates to:
  /// **'PITCH'**
  String get pitchLabel;

  /// No description provided for @rollLabel.
  ///
  /// In en, this message translates to:
  /// **'ROLL'**
  String get rollLabel;

  /// No description provided for @totalTiltLabel.
  ///
  /// In en, this message translates to:
  /// **'TOTAL TILT'**
  String get totalTiltLabel;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get levelLabel;

  /// No description provided for @nearlyLevel.
  ///
  /// In en, this message translates to:
  /// **'Nearly level'**
  String get nearlyLevel;

  /// No description provided for @slightlyTilted.
  ///
  /// In en, this message translates to:
  /// **'Slightly tilted'**
  String get slightlyTilted;

  /// No description provided for @moderatelyTilted.
  ///
  /// In en, this message translates to:
  /// **'Moderately tilted'**
  String get moderatelyTilted;

  /// No description provided for @heavilyTilted.
  ///
  /// In en, this message translates to:
  /// **'Heavily tilted'**
  String get heavilyTilted;

  /// No description provided for @verticalLabel.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get verticalLabel;

  /// No description provided for @accelerometerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Accelerometer sensor unavailable or not responding on this device.'**
  String get accelerometerUnavailable;

  /// No description provided for @weatherDetails.
  ///
  /// In en, this message translates to:
  /// **'DETAILS'**
  String get weatherDetails;

  /// No description provided for @weatherHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get weatherHumidity;

  /// No description provided for @weatherWindSpeed.
  ///
  /// In en, this message translates to:
  /// **'Wind Speed'**
  String get weatherWindSpeed;

  /// No description provided for @weatherPressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get weatherPressure;

  /// No description provided for @weatherUvIndex.
  ///
  /// In en, this message translates to:
  /// **'UV Index'**
  String get weatherUvIndex;

  /// No description provided for @weatherFeelsLike.
  ///
  /// In en, this message translates to:
  /// **'Feels Like'**
  String get weatherFeelsLike;

  /// No description provided for @weatherDayMax.
  ///
  /// In en, this message translates to:
  /// **'Day Max'**
  String get weatherDayMax;

  /// No description provided for @weatherFeelsLikeInline.
  ///
  /// In en, this message translates to:
  /// **'Feels like {temp}°'**
  String weatherFeelsLikeInline(int temp);

  /// No description provided for @weatherWindInline.
  ///
  /// In en, this message translates to:
  /// **'Wind {speed} km/h'**
  String weatherWindInline(String speed);

  /// No description provided for @weather24HourForecast.
  ///
  /// In en, this message translates to:
  /// **'24-HOUR FORECAST'**
  String get weather24HourForecast;

  /// No description provided for @weatherHourly.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get weatherHourly;

  /// No description provided for @weatherDaysForecast.
  ///
  /// In en, this message translates to:
  /// **'{count}-Day Forecast'**
  String weatherDaysForecast(int count);

  /// No description provided for @weatherMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get weatherMin;

  /// No description provided for @weatherMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get weatherMax;

  /// No description provided for @weatherSunriseSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunrise & Sunset'**
  String get weatherSunriseSunset;

  /// No description provided for @weatherLiveGpsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Live GPS Location • Updated {time}'**
  String weatherLiveGpsUpdated(String time);

  /// No description provided for @weatherSelectedCityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Selected City • Updated {time}'**
  String weatherSelectedCityUpdated(String time);

  /// No description provided for @updatedJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get updatedJustNow;

  /// No description provided for @updatedMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String updatedMinutesAgo(int minutes);

  /// No description provided for @updatedHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String updatedHoursAgo(int hours);

  /// No description provided for @searchCityTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search City'**
  String get searchCityTooltip;

  /// No description provided for @weatherUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Unable to update weather data. Check your network connection.'**
  String get weatherUpdateError;

  /// No description provided for @conditionClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get conditionClear;

  /// No description provided for @conditionClouds.
  ///
  /// In en, this message translates to:
  /// **'Clouds'**
  String get conditionClouds;

  /// No description provided for @conditionFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get conditionFog;

  /// No description provided for @conditionDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Drizzle'**
  String get conditionDrizzle;

  /// No description provided for @conditionRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get conditionRain;

  /// No description provided for @conditionSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get conditionSnow;

  /// No description provided for @conditionThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get conditionThunderstorm;

  /// No description provided for @selectLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocationTitle;

  /// No description provided for @searchCityHint.
  ///
  /// In en, this message translates to:
  /// **'Search city or area…'**
  String get searchCityHint;

  /// No description provided for @useCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use Current Location'**
  String get useCurrentLocation;

  /// No description provided for @gpsTrackingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'GPS real-time automatic tracking'**
  String get gpsTrackingSubtitle;

  /// No description provided for @popularCities.
  ///
  /// In en, this message translates to:
  /// **'POPULAR CITIES'**
  String get popularCities;

  /// No description provided for @noMatchingCities.
  ///
  /// In en, this message translates to:
  /// **'No matching cities found.'**
  String get noMatchingCities;

  /// No description provided for @citySearchError.
  ///
  /// In en, this message translates to:
  /// **'Unable to search cities. Check your internet connection.'**
  String get citySearchError;

  /// No description provided for @forecastMetrics.
  ///
  /// In en, this message translates to:
  /// **'FORECAST METRICS'**
  String get forecastMetrics;

  /// No description provided for @lowTempLabel.
  ///
  /// In en, this message translates to:
  /// **'Low: {temp}°'**
  String lowTempLabel(int temp);

  /// No description provided for @maxUvIndex.
  ///
  /// In en, this message translates to:
  /// **'Max UV Index'**
  String get maxUvIndex;

  /// No description provided for @maxWindSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max Wind Speed'**
  String get maxWindSpeed;

  /// No description provided for @peakGusts.
  ///
  /// In en, this message translates to:
  /// **'Peak gusts'**
  String get peakGusts;

  /// No description provided for @precipitationRisk.
  ///
  /// In en, this message translates to:
  /// **'Precipitation Risk'**
  String get precipitationRisk;

  /// No description provided for @rainExpected.
  ///
  /// In en, this message translates to:
  /// **'Rain expected'**
  String get rainExpected;

  /// No description provided for @lowChance.
  ///
  /// In en, this message translates to:
  /// **'Low chance'**
  String get lowChance;

  /// No description provided for @tempRange.
  ///
  /// In en, this message translates to:
  /// **'Temp Range'**
  String get tempRange;

  /// No description provided for @dayNightDelta.
  ///
  /// In en, this message translates to:
  /// **'Day / Night Delta'**
  String get dayNightDelta;

  /// No description provided for @uvLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get uvLow;

  /// No description provided for @uvModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get uvModerate;

  /// No description provided for @uvHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get uvHigh;

  /// No description provided for @uvVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very High'**
  String get uvVeryHigh;

  /// No description provided for @tipRain.
  ///
  /// In en, this message translates to:
  /// **'Carry an umbrella. Rain or showers expected during the day.'**
  String get tipRain;

  /// No description provided for @tipUv.
  ///
  /// In en, this message translates to:
  /// **'High UV exposure expected. Wear sunscreen and sunglasses when outdoors.'**
  String get tipUv;

  /// No description provided for @tipHot.
  ///
  /// In en, this message translates to:
  /// **'Hot weather expected. Stay hydrated and avoid long direct sun exposure.'**
  String get tipHot;

  /// No description provided for @tipFair.
  ///
  /// In en, this message translates to:
  /// **'Fair weather conditions for outdoor navigation and compass calibration.'**
  String get tipFair;

  /// No description provided for @waitingForGpsSignal.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS signal…'**
  String get waitingForGpsSignal;

  /// No description provided for @locationDeniedError.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied.\nGrant permission to view your live GPS position.'**
  String get locationDeniedError;

  /// No description provided for @locationPermanentlyDeniedError.
  ///
  /// In en, this message translates to:
  /// **'Location permission permanently denied.\nEnable it in Settings.'**
  String get locationPermanentlyDeniedError;

  /// No description provided for @locationDisabledError.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled.\nPlease enable GPS.'**
  String get locationDisabledError;

  /// No description provided for @locationUpdatesError.
  ///
  /// In en, this message translates to:
  /// **'Unable to retrieve GPS updates.\nPlease retry.'**
  String get locationUpdatesError;

  /// No description provided for @locationAccessError.
  ///
  /// In en, this message translates to:
  /// **'Unable to access location services.\nPlease retry.'**
  String get locationAccessError;

  /// No description provided for @excellentGps.
  ///
  /// In en, this message translates to:
  /// **'Excellent GPS'**
  String get excellentGps;

  /// No description provided for @goodGps.
  ///
  /// In en, this message translates to:
  /// **'Good GPS  ±{accuracy}m'**
  String goodGps(int accuracy);

  /// No description provided for @weakGps.
  ///
  /// In en, this message translates to:
  /// **'Weak GPS  ±{accuracy}m'**
  String weakGps(int accuracy);

  /// No description provided for @gridRefLabel.
  ///
  /// In en, this message translates to:
  /// **'Grid Ref'**
  String get gridRefLabel;

  /// No description provided for @formatLabel.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get formatLabel;

  /// No description provided for @latitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitudeLabel;

  /// No description provided for @longitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitudeLabel;

  /// No description provided for @altitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get altitudeLabel;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedLabel;

  /// No description provided for @headingLabel.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get headingLabel;

  /// No description provided for @copyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyAction;

  /// No description provided for @shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAction;

  /// No description provided for @sharePinAction.
  ///
  /// In en, this message translates to:
  /// **'Share Pin'**
  String get sharePinAction;

  /// No description provided for @copiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Copied: {text}'**
  String copiedMessage(String text);

  /// No description provided for @unableToCopy.
  ///
  /// In en, this message translates to:
  /// **'Unable to copy coordinates.'**
  String get unableToCopy;

  /// No description provided for @unableToShare.
  ///
  /// In en, this message translates to:
  /// **'Unable to open share menu right now.'**
  String get unableToShare;

  /// No description provided for @unableToSharePin.
  ///
  /// In en, this message translates to:
  /// **'Unable to share map pin.'**
  String get unableToSharePin;

  /// No description provided for @sectionToolsInfo.
  ///
  /// In en, this message translates to:
  /// **'TOOLS & INFO'**
  String get sectionToolsInfo;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'GENERAL'**
  String get sectionGeneral;

  /// No description provided for @sectionOthers.
  ///
  /// In en, this message translates to:
  /// **'OTHERS'**
  String get sectionOthers;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep screen device on'**
  String get keepScreenOn;

  /// No description provided for @enableVibration.
  ///
  /// In en, this message translates to:
  /// **'Enable vibration services'**
  String get enableVibration;

  /// No description provided for @coordinatesFormat.
  ///
  /// In en, this message translates to:
  /// **'Coordinates Format'**
  String get coordinatesFormat;

  /// No description provided for @angleUnit.
  ///
  /// In en, this message translates to:
  /// **'Angle Unit'**
  String get angleUnit;

  /// No description provided for @languageSetting.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSetting;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @sensorStatusItem.
  ///
  /// In en, this message translates to:
  /// **'Sensor Status'**
  String get sensorStatusItem;

  /// No description provided for @rateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate Us'**
  String get rateUs;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'Share with friends'**
  String get shareWithFriends;

  /// No description provided for @customerSupport.
  ///
  /// In en, this message translates to:
  /// **'Customer Support'**
  String get customerSupport;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditions;

  /// No description provided for @unitDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get unitDegree;

  /// No description provided for @unitRadians.
  ///
  /// In en, this message translates to:
  /// **'Radians'**
  String get unitRadians;

  /// No description provided for @unitMilliRadians.
  ///
  /// In en, this message translates to:
  /// **'Milli Radians'**
  String get unitMilliRadians;

  /// No description provided for @unitGradians.
  ///
  /// In en, this message translates to:
  /// **'Gradians'**
  String get unitGradians;

  /// No description provided for @supportDialogDesc.
  ///
  /// In en, this message translates to:
  /// **'Need help with ProCompass, sensor calibration, or have feedback? Contact us at:'**
  String get supportDialogDesc;

  /// No description provided for @copyEmail.
  ///
  /// In en, this message translates to:
  /// **'COPY EMAIL'**
  String get copyEmail;

  /// No description provided for @supportEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Support email copied to clipboard.'**
  String get supportEmailCopied;

  /// No description provided for @shareAppText.
  ///
  /// In en, this message translates to:
  /// **'Check out ProCompass — a digital compass, dual-axis spirit level, live weather forecast, and GPS coordinate finder.'**
  String get shareAppText;

  /// No description provided for @sensorsActiveSummary.
  ///
  /// In en, this message translates to:
  /// **'{active} of {total} sensors active'**
  String sensorsActiveSummary(int active, int total);

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get statusChecking;

  /// No description provided for @statusNoSignal.
  ///
  /// In en, this message translates to:
  /// **'No Signal'**
  String get statusNoSignal;

  /// No description provided for @statusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get statusUnavailable;

  /// No description provided for @statusError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get statusError;

  /// No description provided for @sensorCompassName.
  ///
  /// In en, this message translates to:
  /// **'Compass / Heading Sensor'**
  String get sensorCompassName;

  /// No description provided for @sensorCompassDesc.
  ///
  /// In en, this message translates to:
  /// **'Provides magnetic north azimuth for compass modes'**
  String get sensorCompassDesc;

  /// No description provided for @sensorMagName.
  ///
  /// In en, this message translates to:
  /// **'Magnetometer'**
  String get sensorMagName;

  /// No description provided for @sensorMagDesc.
  ///
  /// In en, this message translates to:
  /// **'Measures ambient magnetic field strength (μT)'**
  String get sensorMagDesc;

  /// No description provided for @sensorAccelName.
  ///
  /// In en, this message translates to:
  /// **'Accelerometer'**
  String get sensorAccelName;

  /// No description provided for @sensorAccelDesc.
  ///
  /// In en, this message translates to:
  /// **'Measures tilt, pitch, and roll for the spirit level'**
  String get sensorAccelDesc;

  /// No description provided for @sensorGyroName.
  ///
  /// In en, this message translates to:
  /// **'Gyroscope'**
  String get sensorGyroName;

  /// No description provided for @sensorGyroDesc.
  ///
  /// In en, this message translates to:
  /// **'Measures device angular rotation rate'**
  String get sensorGyroDesc;

  /// No description provided for @sensorLinearAccelName.
  ///
  /// In en, this message translates to:
  /// **'Linear Acceleration Sensor'**
  String get sensorLinearAccelName;

  /// No description provided for @sensorLinearAccelDesc.
  ///
  /// In en, this message translates to:
  /// **'Measures device motion excluding gravity'**
  String get sensorLinearAccelDesc;

  /// No description provided for @noSignalDetected.
  ///
  /// In en, this message translates to:
  /// **'No signal detected'**
  String get noSignalDetected;

  /// No description provided for @notSupported.
  ///
  /// In en, this message translates to:
  /// **'Not supported'**
  String get notSupported;

  /// No description provided for @waitingCalibration.
  ///
  /// In en, this message translates to:
  /// **'Waiting for calibration'**
  String get waitingCalibration;

  /// No description provided for @rateTitle5.
  ///
  /// In en, this message translates to:
  /// **'We Love You Too! ⭐'**
  String get rateTitle5;

  /// No description provided for @rateTitle4.
  ///
  /// In en, this message translates to:
  /// **'Awesome Experience! ✨'**
  String get rateTitle4;

  /// No description provided for @rateTitle3.
  ///
  /// In en, this message translates to:
  /// **'Good! How Can We Improve? 💡'**
  String get rateTitle3;

  /// No description provided for @rateTitleLow.
  ///
  /// In en, this message translates to:
  /// **'Help Us Improve! 🛠️'**
  String get rateTitleLow;

  /// No description provided for @rateSubtitleHigh.
  ///
  /// In en, this message translates to:
  /// **'Thank you for using ProCompass! Let us know what features you enjoy most.'**
  String get rateSubtitleHigh;

  /// No description provided for @rateSubtitleLow.
  ///
  /// In en, this message translates to:
  /// **'We value your honest feedback. Tell us what we can do better in future updates.'**
  String get rateSubtitleLow;

  /// No description provided for @rateWhatLiked.
  ///
  /// In en, this message translates to:
  /// **'What did you like most?'**
  String get rateWhatLiked;

  /// No description provided for @rateWhatImprove.
  ///
  /// In en, this message translates to:
  /// **'What can we improve?'**
  String get rateWhatImprove;

  /// No description provided for @rateCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Any extra thoughts? (Optional)'**
  String get rateCommentHint;

  /// No description provided for @rateSubmitRating.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT RATING'**
  String get rateSubmitRating;

  /// No description provided for @rateSubmitFeedback.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT FEEDBACK'**
  String get rateSubmitFeedback;

  /// No description provided for @rateMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get rateMaybeLater;

  /// No description provided for @rateThankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get rateThankYou;

  /// No description provided for @rateThankYouBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you for sharing your feedback. We appreciate you using ProCompass!'**
  String get rateThankYouBody;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueAction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'gu',
    'hi',
    'mr',
    'pa',
    'ta',
    'te',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
    case 'pa':
      return AppLocalizationsPa();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
