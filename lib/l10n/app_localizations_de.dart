// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'ProCompass';

  @override
  String get appTagline => 'Präzise & Digital';

  @override
  String get navCompass => 'Kompass';

  @override
  String get navLevel => 'Wasserwaage';

  @override
  String get navWeather => 'Wetter';

  @override
  String get navLocation => 'Standort';

  @override
  String get titleSmartCompass => 'Smart-Kompass';

  @override
  String get titleLevel => 'Wasserwaage';

  @override
  String get titleLiveWeather => 'Live-Wetter';

  @override
  String get titleLiveLocation => 'Live-Standort';

  @override
  String get titleSettings => 'Einstellungen';

  @override
  String get titleSensorStatus => 'Sensorstatus';

  @override
  String get titlePrivacyPolicy => 'Datenschutz';

  @override
  String get titleTermsConditions => 'Nutzungsbedingungen';

  @override
  String get menuTooltip => 'Menü';

  @override
  String get backTooltip => 'Zurück';

  @override
  String get settingsTooltip => 'Einstellungen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get cancel => 'ABBRECHEN';

  @override
  String get close => 'SCHLIESSEN';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get modeCamera => 'Kamera';

  @override
  String get modeDigital => 'Digital';

  @override
  String get modeStandard => 'Standard';

  @override
  String get modeTelescope => 'Teleskop';

  @override
  String get modeNight => 'Nacht';

  @override
  String get modeSatellite => 'Satellit';

  @override
  String get modeMap => 'Karte';

  @override
  String get strengthLabel => 'STÄRKE';

  @override
  String get accuracyHigh => 'Hohe Genauigkeit';

  @override
  String get accuracyMedium => 'Mittlere Genauigkeit';

  @override
  String get accuracyLow => 'Geringe Genauigkeit';

  @override
  String get accuracyUnreliable => 'Unzuverlässig';

  @override
  String get calibrationBanner =>
      'Geringe Genauigkeit — Gerät in einer 8 bewegen, um zu kalibrieren.';

  @override
  String get waitingForGps => 'Warte auf GPS…';

  @override
  String get locating => 'Standort wird gesucht…';

  @override
  String get locationPermissionDenied => 'Standortberechtigung verweigert';

  @override
  String get locationServicesDisabled => 'Standortdienste deaktiviert';

  @override
  String get locationUnavailable => 'Standort nicht verfügbar';

  @override
  String get enableLocationToRefresh =>
      'Standortberechtigung aktivieren, um GPS zu aktualisieren.';

  @override
  String get acquiringGpsFix => 'GPS-Signal wird erfasst…';

  @override
  String get locationPermissionCenterMap =>
      'Standortberechtigung erforderlich, um die Karte zu zentrieren.';

  @override
  String get unableToAcquireGps => 'GPS-Signal derzeit nicht verfügbar.';

  @override
  String get tiltHoldMoreLevel =>
      'Gerät für höhere Genauigkeit waagerechter halten.';

  @override
  String get tiltTooTilted => 'Gerät zu stark geneigt — bitte flach halten!';

  @override
  String get tiltAwayFromYou => 'Geräteoberseite von dir weg neigen';

  @override
  String get tiltTowardYou => 'Geräteoberseite zu dir hin neigen';

  @override
  String get tiltRightDown => 'Rechte Geräteseite nach unten neigen';

  @override
  String get tiltLeftDown => 'Linke Geräteseite nach unten neigen';

  @override
  String get tiltSlightSuffix =>
      ' — leichte Neigung kann Genauigkeit beeinflussen.';

  @override
  String get tiltLargeSuffix => ' — Neigung ist zu groß!';

  @override
  String get startingCamera => 'Kamera wird gestartet...';

  @override
  String get cameraPermissionRequired => 'Kameraberechtigung erforderlich';

  @override
  String get cameraPermissionDesc =>
      'Bitte erlaube Kamerazugriff, um den Kompass über der Live-Ansicht anzuzeigen.';

  @override
  String get grantPermission => 'Zugriff erlauben';

  @override
  String get cameraUnavailable => 'Kameravorschau nicht verfügbar';

  @override
  String get perfectlyLevel => 'Perfekt ausgerichtet!';

  @override
  String get pitchLabel => 'NEIGUNG';

  @override
  String get rollLabel => 'ROLLEN';

  @override
  String get totalTiltLabel => 'GESAMTNEIGUNG';

  @override
  String get levelLabel => 'Waagerecht';

  @override
  String get nearlyLevel => 'Fast waagerecht';

  @override
  String get slightlyTilted => 'Leicht geneigt';

  @override
  String get moderatelyTilted => 'Mäßig geneigt';

  @override
  String get heavilyTilted => 'Stark geneigt';

  @override
  String get verticalLabel => 'Senkrecht';

  @override
  String get accelerometerUnavailable =>
      'Beschleunigungssensor ist auf diesem Gerät nicht verfügbar.';

  @override
  String get weatherDetails => 'DETAILS';

  @override
  String get weatherHumidity => 'Luftfeuchte';

  @override
  String get weatherWindSpeed => 'Wind';

  @override
  String get weatherPressure => 'Luftdruck';

  @override
  String get weatherUvIndex => 'UV-Index';

  @override
  String get weatherFeelsLike => 'Gefühlt';

  @override
  String get weatherDayMax => 'Tagesmax.';

  @override
  String weatherFeelsLikeInline(int temp) {
    return 'Gefühlt $temp°';
  }

  @override
  String weatherWindInline(String speed) {
    return 'Wind $speed km/h';
  }

  @override
  String get weather24HourForecast => '24-STUNDEN-PROGNOSE';

  @override
  String get weatherHourly => 'Stündlich';

  @override
  String weatherDaysForecast(int count) {
    return '$count-Tage-Prognose';
  }

  @override
  String get weatherMin => 'Min';

  @override
  String get weatherMax => 'Max';

  @override
  String get weatherSunriseSunset => 'Sonnenauf- & -untergang';

  @override
  String weatherLiveGpsUpdated(String time) {
    return 'Live-GPS • Aktualisiert $time';
  }

  @override
  String weatherSelectedCityUpdated(String time) {
    return 'Gewählte Stadt • Aktualisiert $time';
  }

  @override
  String get updatedJustNow => 'gerade eben';

  @override
  String updatedMinutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String updatedHoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String get searchCityTooltip => 'Stadt suchen';

  @override
  String get weatherUpdateError =>
      'Wetterdaten konnten nicht aktualisiert werden. Netzwerk prüfen.';

  @override
  String get conditionClear => 'Klar';

  @override
  String get conditionClouds => 'Bewölkt';

  @override
  String get conditionFog => 'Nebel';

  @override
  String get conditionDrizzle => 'Nieselregen';

  @override
  String get conditionRain => 'Regen';

  @override
  String get conditionSnow => 'Schnee';

  @override
  String get conditionThunderstorm => 'Gewitter';

  @override
  String get selectLocationTitle => 'Standort wählen';

  @override
  String get searchCityHint => 'Stadt oder Region suchen…';

  @override
  String get useCurrentLocation => 'Aktuellen Standort nutzen';

  @override
  String get gpsTrackingSubtitle => 'Automatische Echtzeit-GPS-Verfolgung';

  @override
  String get popularCities => 'BELIEBTE STÄDTE';

  @override
  String get noMatchingCities => 'Keine passenden Städte gefunden.';

  @override
  String get citySearchError =>
      'Städtesuche fehlgeschlagen. Internetverbindung prüfen.';

  @override
  String get forecastMetrics => 'PROGNOSEWERTE';

  @override
  String lowTempLabel(int temp) {
    return 'Tief: $temp°';
  }

  @override
  String get maxUvIndex => 'Max. UV-Index';

  @override
  String get maxWindSpeed => 'Max. Windgeschw.';

  @override
  String get peakGusts => 'Spitzenböen';

  @override
  String get precipitationRisk => 'Regenrisiko';

  @override
  String get rainExpected => 'Regen erwartet';

  @override
  String get lowChance => 'Geringe Chance';

  @override
  String get tempRange => 'Temp.-Spanne';

  @override
  String get dayNightDelta => 'Tag-/Nacht-Differenz';

  @override
  String get uvLow => 'Niedrig';

  @override
  String get uvModerate => 'Mäßig';

  @override
  String get uvHigh => 'Hoch';

  @override
  String get uvVeryHigh => 'Sehr hoch';

  @override
  String get tipRain => 'Regenschirm mitnehmen. Heute sind Schauer möglich.';

  @override
  String get tipUv =>
      'Hohe UV-Strahlung erwartet. Sonnenschutz und Sonnenbrille tragen.';

  @override
  String get tipHot =>
      'Warmes Wetter erwartet. Ausreichend trinken und Sonne meiden.';

  @override
  String get tipFair =>
      'Gute Bedingungen für Navigation und Kompasskalibrierung.';

  @override
  String get waitingForGpsSignal => 'Warte auf GPS-Signal…';

  @override
  String get locationDeniedError =>
      'Standortberechtigung verweigert.\nErlaube Zugriff für deine Live-GPS-Position.';

  @override
  String get locationPermanentlyDeniedError =>
      'Standortberechtigung dauerhaft verweigert.\nIn den Einstellungen aktivieren.';

  @override
  String get locationDisabledError =>
      'Standortdienste sind deaktiviert.\nBitte GPS aktivieren.';

  @override
  String get locationUpdatesError =>
      'GPS-Updates nicht verfügbar.\nBitte erneut versuchen.';

  @override
  String get locationAccessError =>
      'Zugriff auf Standortdienste fehlgeschlagen.\nBitte erneut versuchen.';

  @override
  String get excellentGps => 'Hervorragendes GPS';

  @override
  String goodGps(int accuracy) {
    return 'Gutes GPS  ±${accuracy}m';
  }

  @override
  String weakGps(int accuracy) {
    return 'Schwaches GPS  ±${accuracy}m';
  }

  @override
  String get gridRefLabel => 'Gitterref.';

  @override
  String get formatLabel => 'Format';

  @override
  String get latitudeLabel => 'Breitengrad';

  @override
  String get longitudeLabel => 'Längengrad';

  @override
  String get altitudeLabel => 'Höhe';

  @override
  String get speedLabel => 'Geschw.';

  @override
  String get headingLabel => 'Kurs';

  @override
  String get copyAction => 'Kopieren';

  @override
  String get shareAction => 'Teilen';

  @override
  String get sharePinAction => 'Pin teilen';

  @override
  String copiedMessage(String text) {
    return 'Kopiert: $text';
  }

  @override
  String get unableToCopy => 'Koordinaten konnten nicht kopiert werden.';

  @override
  String get unableToShare => 'Teilen-Menü konnte nicht geöffnet werden.';

  @override
  String get unableToSharePin => 'Karten-Pin konnte nicht geteilt werden.';

  @override
  String get sectionToolsInfo => 'WERKZEUGE & INFO';

  @override
  String get sectionGeneral => 'ALLGEMEIN';

  @override
  String get sectionOthers => 'SONSTIGES';

  @override
  String get keepScreenOn => 'Bildschirm aktiv lassen';

  @override
  String get enableVibration => 'Vibration aktivieren';

  @override
  String get coordinatesFormat => 'Koordinatenformat';

  @override
  String get angleUnit => 'Winkeleinheit';

  @override
  String get languageSetting => 'Sprache';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get sensorStatusItem => 'Sensorstatus';

  @override
  String get rateUs => 'Bewerten';

  @override
  String get shareWithFriends => 'Mit Freunden teilen';

  @override
  String get customerSupport => 'Kundensupport';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String get termsConditions => 'Nutzungsbedingungen';

  @override
  String get unitDegree => 'Grad';

  @override
  String get unitRadians => 'Radiant';

  @override
  String get unitMilliRadians => 'Milliradiant';

  @override
  String get unitGradians => 'Neugrad';

  @override
  String get supportDialogDesc =>
      'Brauchst du Hilfe mit ProCompass oder der Kalibrierung? Kontaktiere uns:';

  @override
  String get copyEmail => 'E-MAIL KOPIEREN';

  @override
  String get supportEmailCopied => 'Support-E-Mail kopiert.';

  @override
  String get shareAppText =>
      'Schau dir ProCompass an — Digitalkompass, Wasserwaage, Live-Wetter und GPS-Koordinaten.';

  @override
  String sensorsActiveSummary(int active, int total) {
    return '$active von $total Sensoren aktiv';
  }

  @override
  String get statusActive => 'Aktiv';

  @override
  String get statusChecking => 'Prüfe…';

  @override
  String get statusNoSignal => 'Kein Signal';

  @override
  String get statusUnavailable => 'Nicht verfügbar';

  @override
  String get statusError => 'Fehler';

  @override
  String get sensorCompassName => 'Kompass- / Kurssensor';

  @override
  String get sensorCompassDesc => 'Liefert den magnetischen Nordwinkel';

  @override
  String get sensorMagName => 'Magnetometer';

  @override
  String get sensorMagDesc => 'Misst die Magnetfeldstärke (μT)';

  @override
  String get sensorAccelName => 'Beschleunigungssensor';

  @override
  String get sensorAccelDesc => 'Misst Neigung und Rollen für die Wasserwaage';

  @override
  String get sensorGyroName => 'Gyroskop';

  @override
  String get sensorGyroDesc => 'Misst die Winkelgeschwindigkeit des Geräts';

  @override
  String get sensorLinearAccelName => 'Linearbeschleunigung';

  @override
  String get sensorLinearAccelDesc => 'Misst Bewegung ohne Schwerkraft';

  @override
  String get noSignalDetected => 'Kein Signal erkannt';

  @override
  String get notSupported => 'Nicht unterstützt';

  @override
  String get waitingCalibration => 'Warte auf Kalibrierung';

  @override
  String get rateTitle5 => 'Danke für dein Lob! ⭐';

  @override
  String get rateTitle4 => 'Tolles Erlebnis! ✨';

  @override
  String get rateTitle3 => 'Gut! Wie können wir besser werden? 💡';

  @override
  String get rateTitleLow => 'Hilf uns, besser zu werden! 🛠️';

  @override
  String get rateSubtitleHigh =>
      'Danke, dass du ProCompass nutzt! Sag uns, was dir am besten gefällt.';

  @override
  String get rateSubtitleLow =>
      'Wir schätzen dein Feedback. Was können wir verbessern?';

  @override
  String get rateWhatLiked => 'Was hat dir am meisten gefallen?';

  @override
  String get rateWhatImprove => 'Was können wir verbessern?';

  @override
  String get rateCommentHint => 'Weitere Hinweise? (Optional)';

  @override
  String get rateSubmitRating => 'BEWERTUNG SENDEN';

  @override
  String get rateSubmitFeedback => 'FEEDBACK SENDEN';

  @override
  String get rateMaybeLater => 'Später';

  @override
  String get rateThankYou => 'Vielen Dank!';

  @override
  String get rateThankYouBody => 'Vielen Dank für dein Feedback zu ProCompass!';

  @override
  String get continueAction => 'WEITER';
}
