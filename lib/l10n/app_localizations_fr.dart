// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'ProCompass';

  @override
  String get appTagline => 'Précis et Numérique';

  @override
  String get navCompass => 'Boussole';

  @override
  String get navLevel => 'Niveau';

  @override
  String get navWeather => 'Météo';

  @override
  String get navLocation => 'Position';

  @override
  String get titleSmartCompass => 'Boussole Intelligente';

  @override
  String get titleLevel => 'Niveau';

  @override
  String get titleLiveWeather => 'Météo en Direct';

  @override
  String get titleLiveLocation => 'Position en Direct';

  @override
  String get titleSettings => 'Paramètres';

  @override
  String get titleSensorStatus => 'État des capteurs';

  @override
  String get titlePrivacyPolicy => 'Confidentialité';

  @override
  String get titleTermsConditions => 'Conditions';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get backTooltip => 'Retour';

  @override
  String get settingsTooltip => 'Paramètres';

  @override
  String get retry => 'Réessayer';

  @override
  String get cancel => 'ANNULER';

  @override
  String get close => 'FERMER';

  @override
  String get refresh => 'Actualiser';

  @override
  String get modeCamera => 'Caméra';

  @override
  String get modeDigital => 'Numérique';

  @override
  String get modeStandard => 'Standard';

  @override
  String get modeTelescope => 'Télescope';

  @override
  String get modeNight => 'Nuit';

  @override
  String get modeSatellite => 'Satellite';

  @override
  String get modeMap => 'Carte';

  @override
  String get strengthLabel => 'INTENSITÉ';

  @override
  String get accuracyHigh => 'Haute précision';

  @override
  String get accuracyMedium => 'Précision moyenne';

  @override
  String get accuracyLow => 'Faible précision';

  @override
  String get accuracyUnreliable => 'Peu fiable';

  @override
  String get calibrationBanner =>
      'Faible précision — déplacez l\'appareil en 8 pour calibrer.';

  @override
  String get waitingForGps => 'En attente du GPS…';

  @override
  String get locating => 'Localisation…';

  @override
  String get locationPermissionDenied => 'Autorisation refusée';

  @override
  String get locationServicesDisabled => 'Localisation désactivée';

  @override
  String get locationUnavailable => 'Position indisponible';

  @override
  String get enableLocationToRefresh =>
      'Activez la localisation pour actualiser le GPS.';

  @override
  String get acquiringGpsFix => 'Acquisition du signal GPS…';

  @override
  String get locationPermissionCenterMap =>
      'Autorisation requise pour centrer la carte.';

  @override
  String get unableToAcquireGps => 'Impossible d\'obtenir un signal GPS.';

  @override
  String get tiltHoldMoreLevel =>
      'Tenez l\'appareil plus à plat pour plus de précision.';

  @override
  String get tiltTooTilted => 'Appareil trop incliné — tenez-le à plat !';

  @override
  String get tiltAwayFromYou => 'Inclinez le haut loin de vous';

  @override
  String get tiltTowardYou => 'Inclinez le haut vers vous';

  @override
  String get tiltRightDown => 'Inclinez le côté droit vers le bas';

  @override
  String get tiltLeftDown => 'Inclinez le côté gauche vers le bas';

  @override
  String get tiltSlightSuffix =>
      ' — une légère inclinaison affecte la précision.';

  @override
  String get tiltLargeSuffix => ' — inclinaison excessive !';

  @override
  String get startingCamera => 'Démarrage de la caméra...';

  @override
  String get cameraPermissionRequired => 'Autorisation caméra requise';

  @override
  String get cameraPermissionDesc =>
      'Autorisez la caméra pour afficher la boussole en direct.';

  @override
  String get grantPermission => 'Autoriser';

  @override
  String get cameraUnavailable => 'Aperçu caméra indisponible';

  @override
  String get perfectlyLevel => 'Parfaitement de niveau !';

  @override
  String get pitchLabel => 'TANGAGE';

  @override
  String get rollLabel => 'ROULIS';

  @override
  String get totalTiltLabel => 'INCLINAISON';

  @override
  String get levelLabel => 'De niveau';

  @override
  String get nearlyLevel => 'Presque à niveau';

  @override
  String get slightlyTilted => 'Légèrement incliné';

  @override
  String get moderatelyTilted => 'Modérément incliné';

  @override
  String get heavilyTilted => 'Fortement incliné';

  @override
  String get verticalLabel => 'Vertical';

  @override
  String get accelerometerUnavailable =>
      'Accéléromètre indisponible sur cet appareil.';

  @override
  String get weatherDetails => 'DÉTAILS';

  @override
  String get weatherHumidity => 'Humidité';

  @override
  String get weatherWindSpeed => 'Vent';

  @override
  String get weatherPressure => 'Pression';

  @override
  String get weatherUvIndex => 'Indice UV';

  @override
  String get weatherFeelsLike => 'Ressenti';

  @override
  String get weatherDayMax => 'Max. jour';

  @override
  String weatherFeelsLikeInline(int temp) {
    return 'Ressenti $temp°';
  }

  @override
  String weatherWindInline(String speed) {
    return 'Vent $speed km/h';
  }

  @override
  String get weather24HourForecast => 'PRÉVISIONS 24 HEURES';

  @override
  String get weatherHourly => 'Horaire';

  @override
  String weatherDaysForecast(int count) {
    return 'Prévisions $count jours';
  }

  @override
  String get weatherMin => 'Min';

  @override
  String get weatherMax => 'Max';

  @override
  String get weatherSunriseSunset => 'Lever & Coucher du soleil';

  @override
  String weatherLiveGpsUpdated(String time) {
    return 'GPS en direct • Mis à jour $time';
  }

  @override
  String weatherSelectedCityUpdated(String time) {
    return 'Ville choisie • Mis à jour $time';
  }

  @override
  String get updatedJustNow => 'à l\'instant';

  @override
  String updatedMinutesAgo(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String updatedHoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String get searchCityTooltip => 'Rechercher une ville';

  @override
  String get weatherUpdateError =>
      'Impossible d\'actualiser la météo. Vérifiez le réseau.';

  @override
  String get conditionClear => 'Clair';

  @override
  String get conditionClouds => 'Nuageux';

  @override
  String get conditionFog => 'Brouillard';

  @override
  String get conditionDrizzle => 'Bruine';

  @override
  String get conditionRain => 'Pluie';

  @override
  String get conditionSnow => 'Neige';

  @override
  String get conditionThunderstorm => 'Orage';

  @override
  String get selectLocationTitle => 'Choisir un lieu';

  @override
  String get searchCityHint => 'Rechercher une ville…';

  @override
  String get useCurrentLocation => 'Utiliser la position actuelle';

  @override
  String get gpsTrackingSubtitle => 'Suivi GPS automatique en temps réel';

  @override
  String get popularCities => 'VILLES POPULAIRES';

  @override
  String get noMatchingCities => 'Aucune ville correspondante.';

  @override
  String get citySearchError =>
      'Recherche impossible. Vérifiez votre connexion.';

  @override
  String get forecastMetrics => 'MÉTRIQUES PRÉVISIONS';

  @override
  String lowTempLabel(int temp) {
    return 'Min : $temp°';
  }

  @override
  String get maxUvIndex => 'Indice UV max.';

  @override
  String get maxWindSpeed => 'Vent max.';

  @override
  String get peakGusts => 'Rafales';

  @override
  String get precipitationRisk => 'Risque de pluie';

  @override
  String get rainExpected => 'Pluie prévue';

  @override
  String get lowChance => 'Faible risque';

  @override
  String get tempRange => 'Écart thermique';

  @override
  String get dayNightDelta => 'Delta jour / nuit';

  @override
  String get uvLow => 'Faible';

  @override
  String get uvModerate => 'Modéré';

  @override
  String get uvHigh => 'Élevé';

  @override
  String get uvVeryHigh => 'Très élevé';

  @override
  String get tipRain => 'Prenez un parapluie. Pluie prévue aujourd\'hui.';

  @override
  String get tipUv => 'UV élevés. Portez crème solaire et lunettes.';

  @override
  String get tipHot => 'Temps chaud. Pensez à bien vous hydrater.';

  @override
  String get tipFair => 'Bonnes conditions pour la navigation.';

  @override
  String get waitingForGpsSignal => 'En attente du signal GPS…';

  @override
  String get locationDeniedError =>
      'Autorisation refusée.\nAutorisez l\'accès pour voir votre position.';

  @override
  String get locationPermanentlyDeniedError =>
      'Autorisation refusée définitivement.\nActivez-la dans les Réglages.';

  @override
  String get locationDisabledError =>
      'Localisation désactivée.\nVeuillez activer le GPS.';

  @override
  String get locationUpdatesError =>
      'Impossible de récupérer le GPS.\nRéessayez.';

  @override
  String get locationAccessError =>
      'Services de localisation indisponibles.\nRéessayez.';

  @override
  String get excellentGps => 'GPS excellent';

  @override
  String goodGps(int accuracy) {
    return 'Bon GPS  ±${accuracy}m';
  }

  @override
  String weakGps(int accuracy) {
    return 'GPS faible  ±${accuracy}m';
  }

  @override
  String get gridRefLabel => 'Grille';

  @override
  String get formatLabel => 'Format';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get altitudeLabel => 'Altitude';

  @override
  String get speedLabel => 'Vitesse';

  @override
  String get headingLabel => 'Cap';

  @override
  String get copyAction => 'Copier';

  @override
  String get shareAction => 'Partager';

  @override
  String get sharePinAction => 'Partager repère';

  @override
  String copiedMessage(String text) {
    return 'Copié : $text';
  }

  @override
  String get unableToCopy => 'Impossible de copier les coordonnées.';

  @override
  String get unableToShare => 'Impossible d\'ouvrir le menu de partage.';

  @override
  String get unableToSharePin => 'Impossible de partager le repère.';

  @override
  String get sectionToolsInfo => 'OUTILS & INFOS';

  @override
  String get sectionGeneral => 'GÉNÉRAL';

  @override
  String get sectionOthers => 'AUTRES';

  @override
  String get keepScreenOn => 'Garder l\'écran allumé';

  @override
  String get enableVibration => 'Activer les vibrations';

  @override
  String get coordinatesFormat => 'Format des coordonnées';

  @override
  String get angleUnit => 'Unité d\'angle';

  @override
  String get languageSetting => 'Langue';

  @override
  String get systemDefault => 'Langue du système';

  @override
  String get sensorStatusItem => 'État des capteurs';

  @override
  String get rateUs => 'Évaluer';

  @override
  String get shareWithFriends => 'Partager';

  @override
  String get customerSupport => 'Support client';

  @override
  String get privacyPolicy => 'Confidentialité';

  @override
  String get termsConditions => 'Conditions';

  @override
  String get unitDegree => 'Degré';

  @override
  String get unitRadians => 'Radians';

  @override
  String get unitMilliRadians => 'Milliradians';

  @override
  String get unitGradians => 'Grades';

  @override
  String get supportDialogDesc =>
      'Besoin d\'aide avec ProCompass ? Contactez-nous :';

  @override
  String get copyEmail => 'COPIER E-MAIL';

  @override
  String get supportEmailCopied => 'E-mail du support copié.';

  @override
  String get shareAppText =>
      'Découvrez ProCompass — boussole, niveau, météo en direct et GPS.';

  @override
  String sensorsActiveSummary(int active, int total) {
    return '$active sur $total capteurs actifs';
  }

  @override
  String get statusActive => 'Actif';

  @override
  String get statusChecking => 'Vérification…';

  @override
  String get statusNoSignal => 'Aucun signal';

  @override
  String get statusUnavailable => 'Indisponible';

  @override
  String get statusError => 'Erreur';

  @override
  String get sensorCompassName => 'Capteur boussole';

  @override
  String get sensorCompassDesc => 'Fournit le nord magnétique';

  @override
  String get sensorMagName => 'Magnétomètre';

  @override
  String get sensorMagDesc => 'Mesure le champ magnétique (μT)';

  @override
  String get sensorAccelName => 'Accéléromètre';

  @override
  String get sensorAccelDesc => 'Mesure l\'inclinaison pour le niveau';

  @override
  String get sensorGyroName => 'Gyroscope';

  @override
  String get sensorGyroDesc => 'Mesure la vitesse de rotation';

  @override
  String get sensorLinearAccelName => 'Accélération linéaire';

  @override
  String get sensorLinearAccelDesc => 'Mesure le mouvement sans gravité';

  @override
  String get noSignalDetected => 'Aucun signal détecté';

  @override
  String get notSupported => 'Non pris en charge';

  @override
  String get waitingCalibration => 'En attente de calibrage';

  @override
  String get rateTitle5 => 'Merci beaucoup ! ⭐';

  @override
  String get rateTitle4 => 'Super expérience ! ✨';

  @override
  String get rateTitle3 => 'Bien ! Comment améliorer ? 💡';

  @override
  String get rateTitleLow => 'Aidez-nous à améliorer ! 🛠️';

  @override
  String get rateSubtitleHigh =>
      'Merci d\'utiliser ProCompass ! Dites-nous ce que vous aimez.';

  @override
  String get rateSubtitleLow => 'Votre avis honnête compte beaucoup.';

  @override
  String get rateWhatLiked => 'Qu\'avez-vous préféré ?';

  @override
  String get rateWhatImprove => 'Que pouvons-nous améliorer ?';

  @override
  String get rateCommentHint => 'Autres remarques ? (Optionnel)';

  @override
  String get rateSubmitRating => 'ENVOYER LA NOTE';

  @override
  String get rateSubmitFeedback => 'ENVOYER L\'AVIS';

  @override
  String get rateMaybeLater => 'Plus tard';

  @override
  String get rateThankYou => 'Merci !';

  @override
  String get rateThankYouBody => 'Merci pour vos commentaires !';

  @override
  String get continueAction => 'CONTINUER';
}
