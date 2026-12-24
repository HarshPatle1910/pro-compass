// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ProCompass';

  @override
  String get appTagline => 'Accurate & Digital';

  @override
  String get navCompass => 'Compass';

  @override
  String get navLevel => 'Level';

  @override
  String get navWeather => 'Weather';

  @override
  String get navLocation => 'Location';

  @override
  String get titleSmartCompass => 'Smart Compass';

  @override
  String get titleLevel => 'Level';

  @override
  String get titleLiveWeather => 'Live Weather';

  @override
  String get titleLiveLocation => 'Live Location';

  @override
  String get titleSettings => 'Settings';

  @override
  String get titleSensorStatus => 'Sensor Status';

  @override
  String get titlePrivacyPolicy => 'Privacy Policy';

  @override
  String get titleTermsConditions => 'Terms & Conditions';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get backTooltip => 'Back';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'CANCEL';

  @override
  String get close => 'CLOSE';

  @override
  String get refresh => 'Refresh';

  @override
  String get modeCamera => 'Camera';

  @override
  String get modeDigital => 'Digital';

  @override
  String get modeStandard => 'Standard';

  @override
  String get modeTelescope => 'Telescope';

  @override
  String get modeNight => 'Night';

  @override
  String get modeSatellite => 'Satellite';

  @override
  String get modeMap => 'Map';

  @override
  String get strengthLabel => 'STRENGTH';

  @override
  String get accuracyHigh => 'High Accuracy';

  @override
  String get accuracyMedium => 'Medium Accuracy';

  @override
  String get accuracyLow => 'Low Accuracy';

  @override
  String get accuracyUnreliable => 'Unreliable';

  @override
  String get calibrationBanner =>
      'Low accuracy — move device in a figure-8 to calibrate.';

  @override
  String get waitingForGps => 'Waiting for GPS…';

  @override
  String get locating => 'Locating…';

  @override
  String get locationPermissionDenied => 'Location permission denied';

  @override
  String get locationServicesDisabled => 'Location services disabled';

  @override
  String get locationUnavailable => 'Location unavailable';

  @override
  String get enableLocationToRefresh =>
      'Enable location permission to refresh GPS coordinates.';

  @override
  String get acquiringGpsFix => 'Acquiring GPS location fix…';

  @override
  String get locationPermissionCenterMap =>
      'Location permission is required to center map.';

  @override
  String get unableToAcquireGps => 'Unable to acquire GPS fix right now.';

  @override
  String get tiltHoldMoreLevel => 'Hold device more level for accuracy.';

  @override
  String get tiltTooTilted => 'Device is too tilted — hold it flat!';

  @override
  String get tiltAwayFromYou => 'Tilt top of device away from you';

  @override
  String get tiltTowardYou => 'Tilt top of device toward you';

  @override
  String get tiltRightDown => 'Tilt device right side down';

  @override
  String get tiltLeftDown => 'Tilt device left side down';

  @override
  String get tiltSlightSuffix => ' — slight tilt may affect accuracy.';

  @override
  String get tiltLargeSuffix => ' — tilt is too large!';

  @override
  String get startingCamera => 'Starting camera...';

  @override
  String get cameraPermissionRequired => 'Camera Permission Required';

  @override
  String get cameraPermissionDesc =>
      'To view the live compass overlay on your surroundings, please grant camera access.';

  @override
  String get grantPermission => 'Grant Permission';

  @override
  String get cameraUnavailable => 'Camera preview unavailable';

  @override
  String get perfectlyLevel => 'Perfectly Level!';

  @override
  String get pitchLabel => 'PITCH';

  @override
  String get rollLabel => 'ROLL';

  @override
  String get totalTiltLabel => 'TOTAL TILT';

  @override
  String get levelLabel => 'Level';

  @override
  String get nearlyLevel => 'Nearly level';

  @override
  String get slightlyTilted => 'Slightly tilted';

  @override
  String get moderatelyTilted => 'Moderately tilted';

  @override
  String get heavilyTilted => 'Heavily tilted';

  @override
  String get verticalLabel => 'Vertical';

  @override
  String get accelerometerUnavailable =>
      'Accelerometer sensor unavailable or not responding on this device.';

  @override
  String get weatherDetails => 'DETAILS';

  @override
  String get weatherHumidity => 'Humidity';

  @override
  String get weatherWindSpeed => 'Wind Speed';

  @override
  String get weatherPressure => 'Pressure';

  @override
  String get weatherUvIndex => 'UV Index';

  @override
  String get weatherFeelsLike => 'Feels Like';

  @override
  String get weatherDayMax => 'Day Max';

  @override
  String weatherFeelsLikeInline(int temp) {
    return 'Feels like $temp°';
  }

  @override
  String weatherWindInline(String speed) {
    return 'Wind $speed km/h';
  }

  @override
  String get weather24HourForecast => '24-HOUR FORECAST';

  @override
  String get weatherHourly => 'Hourly';

  @override
  String weatherDaysForecast(int count) {
    return '$count-Day Forecast';
  }

  @override
  String get weatherMin => 'Min';

  @override
  String get weatherMax => 'Max';

  @override
  String get weatherSunriseSunset => 'Sunrise & Sunset';

  @override
  String weatherLiveGpsUpdated(String time) {
    return 'Live GPS Location • Updated $time';
  }

  @override
  String weatherSelectedCityUpdated(String time) {
    return 'Selected City • Updated $time';
  }

  @override
  String get updatedJustNow => 'just now';

  @override
  String updatedMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String updatedHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String get searchCityTooltip => 'Search City';

  @override
  String get weatherUpdateError =>
      'Unable to update weather data. Check your network connection.';

  @override
  String get conditionClear => 'Clear';

  @override
  String get conditionClouds => 'Clouds';

  @override
  String get conditionFog => 'Fog';

  @override
  String get conditionDrizzle => 'Drizzle';

  @override
  String get conditionRain => 'Rain';

  @override
  String get conditionSnow => 'Snow';

  @override
  String get conditionThunderstorm => 'Thunderstorm';

  @override
  String get selectLocationTitle => 'Select Location';

  @override
  String get searchCityHint => 'Search city or area…';

  @override
  String get useCurrentLocation => 'Use Current Location';

  @override
  String get gpsTrackingSubtitle => 'GPS real-time automatic tracking';

  @override
  String get popularCities => 'POPULAR CITIES';

  @override
  String get noMatchingCities => 'No matching cities found.';

  @override
  String get citySearchError =>
      'Unable to search cities. Check your internet connection.';

  @override
  String get forecastMetrics => 'FORECAST METRICS';

  @override
  String lowTempLabel(int temp) {
    return 'Low: $temp°';
  }

  @override
  String get maxUvIndex => 'Max UV Index';

  @override
  String get maxWindSpeed => 'Max Wind Speed';

  @override
  String get peakGusts => 'Peak gusts';

  @override
  String get precipitationRisk => 'Precipitation Risk';

  @override
  String get rainExpected => 'Rain expected';

  @override
  String get lowChance => 'Low chance';

  @override
  String get tempRange => 'Temp Range';

  @override
  String get dayNightDelta => 'Day / Night Delta';

  @override
  String get uvLow => 'Low';

  @override
  String get uvModerate => 'Moderate';

  @override
  String get uvHigh => 'High';

  @override
  String get uvVeryHigh => 'Very High';

  @override
  String get tipRain =>
      'Carry an umbrella. Rain or showers expected during the day.';

  @override
  String get tipUv =>
      'High UV exposure expected. Wear sunscreen and sunglasses when outdoors.';

  @override
  String get tipHot =>
      'Hot weather expected. Stay hydrated and avoid long direct sun exposure.';

  @override
  String get tipFair =>
      'Fair weather conditions for outdoor navigation and compass calibration.';

  @override
  String get waitingForGpsSignal => 'Waiting for GPS signal…';

  @override
  String get locationDeniedError =>
      'Location permission denied.\nGrant permission to view your live GPS position.';

  @override
  String get locationPermanentlyDeniedError =>
      'Location permission permanently denied.\nEnable it in Settings.';

  @override
  String get locationDisabledError =>
      'Location services are disabled.\nPlease enable GPS.';

  @override
  String get locationUpdatesError =>
      'Unable to retrieve GPS updates.\nPlease retry.';

  @override
  String get locationAccessError =>
      'Unable to access location services.\nPlease retry.';

  @override
  String get excellentGps => 'Excellent GPS';

  @override
  String goodGps(int accuracy) {
    return 'Good GPS  ±${accuracy}m';
  }

  @override
  String weakGps(int accuracy) {
    return 'Weak GPS  ±${accuracy}m';
  }

  @override
  String get gridRefLabel => 'Grid Ref';

  @override
  String get formatLabel => 'Format';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get altitudeLabel => 'Altitude';

  @override
  String get speedLabel => 'Speed';

  @override
  String get headingLabel => 'Heading';

  @override
  String get copyAction => 'Copy';

  @override
  String get shareAction => 'Share';

  @override
  String get sharePinAction => 'Share Pin';

  @override
  String copiedMessage(String text) {
    return 'Copied: $text';
  }

  @override
  String get unableToCopy => 'Unable to copy coordinates.';

  @override
  String get unableToShare => 'Unable to open share menu right now.';

  @override
  String get unableToSharePin => 'Unable to share map pin.';

  @override
  String get sectionToolsInfo => 'TOOLS & INFO';

  @override
  String get sectionGeneral => 'GENERAL';

  @override
  String get sectionOthers => 'OTHERS';

  @override
  String get keepScreenOn => 'Keep screen device on';

  @override
  String get enableVibration => 'Enable vibration services';

  @override
  String get coordinatesFormat => 'Coordinates Format';

  @override
  String get angleUnit => 'Angle Unit';

  @override
  String get languageSetting => 'Language';

  @override
  String get systemDefault => 'System Default';

  @override
  String get sensorStatusItem => 'Sensor Status';

  @override
  String get rateUs => 'Rate Us';

  @override
  String get shareWithFriends => 'Share with friends';

  @override
  String get customerSupport => 'Customer Support';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsConditions => 'Terms & Conditions';

  @override
  String get unitDegree => 'Degree';

  @override
  String get unitRadians => 'Radians';

  @override
  String get unitMilliRadians => 'Milli Radians';

  @override
  String get unitGradians => 'Gradians';

  @override
  String get supportDialogDesc =>
      'Need help with ProCompass, sensor calibration, or have feedback? Contact us at:';

  @override
  String get copyEmail => 'COPY EMAIL';

  @override
  String get supportEmailCopied => 'Support email copied to clipboard.';

  @override
  String get shareAppText =>
      'Check out ProCompass — a digital compass, dual-axis spirit level, live weather forecast, and GPS coordinate finder.';

  @override
  String sensorsActiveSummary(int active, int total) {
    return '$active of $total sensors active';
  }

  @override
  String get statusActive => 'Active';

  @override
  String get statusChecking => 'Checking…';

  @override
  String get statusNoSignal => 'No Signal';

  @override
  String get statusUnavailable => 'Unavailable';

  @override
  String get statusError => 'Error';

  @override
  String get sensorCompassName => 'Compass / Heading Sensor';

  @override
  String get sensorCompassDesc =>
      'Provides magnetic north azimuth for compass modes';

  @override
  String get sensorMagName => 'Magnetometer';

  @override
  String get sensorMagDesc => 'Measures ambient magnetic field strength (μT)';

  @override
  String get sensorAccelName => 'Accelerometer';

  @override
  String get sensorAccelDesc =>
      'Measures tilt, pitch, and roll for the spirit level';

  @override
  String get sensorGyroName => 'Gyroscope';

  @override
  String get sensorGyroDesc => 'Measures device angular rotation rate';

  @override
  String get sensorLinearAccelName => 'Linear Acceleration Sensor';

  @override
  String get sensorLinearAccelDesc =>
      'Measures device motion excluding gravity';

  @override
  String get noSignalDetected => 'No signal detected';

  @override
  String get notSupported => 'Not supported';

  @override
  String get waitingCalibration => 'Waiting for calibration';

  @override
  String get rateTitle5 => 'We Love You Too! ⭐';

  @override
  String get rateTitle4 => 'Awesome Experience! ✨';

  @override
  String get rateTitle3 => 'Good! How Can We Improve? 💡';

  @override
  String get rateTitleLow => 'Help Us Improve! 🛠️';

  @override
  String get rateSubtitleHigh =>
      'Thank you for using ProCompass! Let us know what features you enjoy most.';

  @override
  String get rateSubtitleLow =>
      'We value your honest feedback. Tell us what we can do better in future updates.';

  @override
  String get rateWhatLiked => 'What did you like most?';

  @override
  String get rateWhatImprove => 'What can we improve?';

  @override
  String get rateCommentHint => 'Any extra thoughts? (Optional)';

  @override
  String get rateSubmitRating => 'SUBMIT RATING';

  @override
  String get rateSubmitFeedback => 'SUBMIT FEEDBACK';

  @override
  String get rateMaybeLater => 'Maybe Later';

  @override
  String get rateThankYou => 'Thank You!';

  @override
  String get rateThankYouBody =>
      'Thank you for sharing your feedback. We appreciate you using ProCompass!';

  @override
  String get continueAction => 'CONTINUE';
}
