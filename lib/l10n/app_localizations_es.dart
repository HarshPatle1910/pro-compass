// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'ProCompass';

  @override
  String get appTagline => 'Preciso y Digital';

  @override
  String get navCompass => 'Brújula';

  @override
  String get navLevel => 'Nivel';

  @override
  String get navWeather => 'Clima';

  @override
  String get navLocation => 'Ubicación';

  @override
  String get titleSmartCompass => 'Brújula Inteligente';

  @override
  String get titleLevel => 'Nivel';

  @override
  String get titleLiveWeather => 'Clima en Vivo';

  @override
  String get titleLiveLocation => 'Ubicación en Vivo';

  @override
  String get titleSettings => 'Ajustes';

  @override
  String get titleSensorStatus => 'Estado de Sensores';

  @override
  String get titlePrivacyPolicy => 'Política de Privacidad';

  @override
  String get titleTermsConditions => 'Términos y Condiciones';

  @override
  String get menuTooltip => 'Menú';

  @override
  String get backTooltip => 'Atrás';

  @override
  String get settingsTooltip => 'Ajustes';

  @override
  String get retry => 'Reintentar';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get close => 'CERRAR';

  @override
  String get refresh => 'Actualizar';

  @override
  String get modeCamera => 'Cámara';

  @override
  String get modeDigital => 'Digital';

  @override
  String get modeStandard => 'Estándar';

  @override
  String get modeTelescope => 'Telescopio';

  @override
  String get modeNight => 'Noche';

  @override
  String get modeSatellite => 'Satélite';

  @override
  String get modeMap => 'Mapa';

  @override
  String get strengthLabel => 'INTENSIDAD';

  @override
  String get accuracyHigh => 'Alta precisión';

  @override
  String get accuracyMedium => 'Precisión media';

  @override
  String get accuracyLow => 'Baja precisión';

  @override
  String get accuracyUnreliable => 'Poco fiable';

  @override
  String get calibrationBanner =>
      'Baja precisión — mueve el dispositivo en forma de 8 para calibrar.';

  @override
  String get waitingForGps => 'Esperando GPS…';

  @override
  String get locating => 'Localizando…';

  @override
  String get locationPermissionDenied => 'Permiso de ubicación denegado';

  @override
  String get locationServicesDisabled => 'Servicios de ubicación desactivados';

  @override
  String get locationUnavailable => 'Ubicación no disponible';

  @override
  String get enableLocationToRefresh =>
      'Activa el permiso de ubicación para actualizar el GPS.';

  @override
  String get acquiringGpsFix => 'Obteniendo señal GPS…';

  @override
  String get locationPermissionCenterMap =>
      'Se requiere permiso de ubicación para centrar el mapa.';

  @override
  String get unableToAcquireGps => 'No se pudo obtener señal GPS ahora.';

  @override
  String get tiltHoldMoreLevel =>
      'Mantén el dispositivo más nivelado para mayor precisión.';

  @override
  String get tiltTooTilted => 'Demasiado inclinado — ¡mantenlo plano!';

  @override
  String get tiltAwayFromYou => 'Inclina la parte superior lejos de ti';

  @override
  String get tiltTowardYou => 'Inclina la parte superior hacia ti';

  @override
  String get tiltRightDown => 'Inclina el lado derecho hacia abajo';

  @override
  String get tiltLeftDown => 'Inclina el lado izquierdo hacia abajo';

  @override
  String get tiltSlightSuffix =>
      ' — una leve inclinación puede afectar la precisión.';

  @override
  String get tiltLargeSuffix => ' — ¡la inclinación es demasiado grande!';

  @override
  String get startingCamera => 'Iniciando cámara...';

  @override
  String get cameraPermissionRequired => 'Permiso de cámara requerido';

  @override
  String get cameraPermissionDesc =>
      'Concede acceso a la cámara para ver la brújula sobre tu entorno.';

  @override
  String get grantPermission => 'Conceder permiso';

  @override
  String get cameraUnavailable => 'Vista previa de cámara no disponible';

  @override
  String get perfectlyLevel => '¡Perfectamente nivelado!';

  @override
  String get pitchLabel => 'CABECEO';

  @override
  String get rollLabel => 'ALABEO';

  @override
  String get totalTiltLabel => 'INCLINACIÓN TOTAL';

  @override
  String get levelLabel => 'Nivelado';

  @override
  String get nearlyLevel => 'Casi nivelado';

  @override
  String get slightlyTilted => 'Ligeramente inclinado';

  @override
  String get moderatelyTilted => 'Moderadamente inclinado';

  @override
  String get heavilyTilted => 'Muy inclinado';

  @override
  String get verticalLabel => 'Vertical';

  @override
  String get accelerometerUnavailable =>
      'Acelerómetro no disponible en este dispositivo.';

  @override
  String get weatherDetails => 'DETALLES';

  @override
  String get weatherHumidity => 'Humedad';

  @override
  String get weatherWindSpeed => 'Viento';

  @override
  String get weatherPressure => 'Presión';

  @override
  String get weatherUvIndex => 'Índice UV';

  @override
  String get weatherFeelsLike => 'Sensación';

  @override
  String get weatherDayMax => 'Máx. día';

  @override
  String weatherFeelsLikeInline(int temp) {
    return 'Sensación $temp°';
  }

  @override
  String weatherWindInline(String speed) {
    return 'Viento $speed km/h';
  }

  @override
  String get weather24HourForecast => 'PRONÓSTICO 24 HORAS';

  @override
  String get weatherHourly => 'Por hora';

  @override
  String weatherDaysForecast(int count) {
    return 'Pronóstico de $count días';
  }

  @override
  String get weatherMin => 'Mín';

  @override
  String get weatherMax => 'Máx';

  @override
  String get weatherSunriseSunset => 'Amanecer y Atardecer';

  @override
  String weatherLiveGpsUpdated(String time) {
    return 'GPS en vivo • Actualizado $time';
  }

  @override
  String weatherSelectedCityUpdated(String time) {
    return 'Ciudad elegida • Actualizado $time';
  }

  @override
  String get updatedJustNow => 'ahora';

  @override
  String updatedMinutesAgo(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String updatedHoursAgo(int hours) {
    return 'hace $hours h';
  }

  @override
  String get searchCityTooltip => 'Buscar ciudad';

  @override
  String get weatherUpdateError =>
      'No se pudo actualizar el clima. Revisa tu conexión.';

  @override
  String get conditionClear => 'Despejado';

  @override
  String get conditionClouds => 'Nublado';

  @override
  String get conditionFog => 'Niebla';

  @override
  String get conditionDrizzle => 'Llovizna';

  @override
  String get conditionRain => 'Lluvia';

  @override
  String get conditionSnow => 'Nieve';

  @override
  String get conditionThunderstorm => 'Tormenta';

  @override
  String get selectLocationTitle => 'Seleccionar ubicación';

  @override
  String get searchCityHint => 'Buscar ciudad o zona…';

  @override
  String get useCurrentLocation => 'Usar ubicación actual';

  @override
  String get gpsTrackingSubtitle => 'Seguimiento GPS automático en tiempo real';

  @override
  String get popularCities => 'CIUDADES POPULARES';

  @override
  String get noMatchingCities => 'No se encontraron ciudades.';

  @override
  String get citySearchError =>
      'No se pudieron buscar ciudades. Revisa tu conexión.';

  @override
  String get forecastMetrics => 'MÉTRICAS DEL PRONÓSTICO';

  @override
  String lowTempLabel(int temp) {
    return 'Mín: $temp°';
  }

  @override
  String get maxUvIndex => 'Índice UV máx.';

  @override
  String get maxWindSpeed => 'Viento máx.';

  @override
  String get peakGusts => 'Ráfagas';

  @override
  String get precipitationRisk => 'Prob. de lluvia';

  @override
  String get rainExpected => 'Lluvia esperada';

  @override
  String get lowChance => 'Baja prob.';

  @override
  String get tempRange => 'Rango térmico';

  @override
  String get dayNightDelta => 'Diferencia día/noche';

  @override
  String get uvLow => 'Bajo';

  @override
  String get uvModerate => 'Moderado';

  @override
  String get uvHigh => 'Alto';

  @override
  String get uvVeryHigh => 'Muy alto';

  @override
  String get tipRain => 'Lleva paraguas. Se esperan lluvias durante el día.';

  @override
  String get tipUv => 'Alta radiación UV. Usa protector solar y gafas.';

  @override
  String get tipHot => 'Clima caluroso. Mantente hidratado.';

  @override
  String get tipFair => 'Buenas condiciones para navegación y calibración.';

  @override
  String get waitingForGpsSignal => 'Esperando señal GPS…';

  @override
  String get locationDeniedError =>
      'Permiso de ubicación denegado.\nOtorga permiso para ver tu GPS en vivo.';

  @override
  String get locationPermanentlyDeniedError =>
      'Permiso denegado permanentemente.\nActívalo en Ajustes.';

  @override
  String get locationDisabledError =>
      'Ubicación desactivada.\nPor favor activa el GPS.';

  @override
  String get locationUpdatesError =>
      'No se pudieron obtener datos GPS.\nReintenta.';

  @override
  String get locationAccessError =>
      'No se pudo acceder a los servicios de ubicación.\nReintenta.';

  @override
  String get excellentGps => 'GPS excelente';

  @override
  String goodGps(int accuracy) {
    return 'Buen GPS  ±${accuracy}m';
  }

  @override
  String weakGps(int accuracy) {
    return 'GPS débil  ±${accuracy}m';
  }

  @override
  String get gridRefLabel => 'Cuadrícula';

  @override
  String get formatLabel => 'Formato';

  @override
  String get latitudeLabel => 'Latitud';

  @override
  String get longitudeLabel => 'Longitud';

  @override
  String get altitudeLabel => 'Altitud';

  @override
  String get speedLabel => 'Velocidad';

  @override
  String get headingLabel => 'Rumbo';

  @override
  String get copyAction => 'Copiar';

  @override
  String get shareAction => 'Compartir';

  @override
  String get sharePinAction => 'Compartir pin';

  @override
  String copiedMessage(String text) {
    return 'Copiado: $text';
  }

  @override
  String get unableToCopy => 'No se pudieron copiar las coordenadas.';

  @override
  String get unableToShare => 'No se pudo abrir el menú de compartir.';

  @override
  String get unableToSharePin => 'No se pudo compartir el pin.';

  @override
  String get sectionToolsInfo => 'HERRAMIENTAS E INFO';

  @override
  String get sectionGeneral => 'GENERAL';

  @override
  String get sectionOthers => 'OTROS';

  @override
  String get keepScreenOn => 'Mantener pantalla encendida';

  @override
  String get enableVibration => 'Activar vibración';

  @override
  String get coordinatesFormat => 'Formato de coordenadas';

  @override
  String get angleUnit => 'Unidad de ángulo';

  @override
  String get languageSetting => 'Idioma';

  @override
  String get systemDefault => 'Predeterminado del sistema';

  @override
  String get sensorStatusItem => 'Estado de sensores';

  @override
  String get rateUs => 'Califícanos';

  @override
  String get shareWithFriends => 'Compartir con amigos';

  @override
  String get customerSupport => 'Soporte técnico';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get termsConditions => 'Términos y Condiciones';

  @override
  String get unitDegree => 'Grados';

  @override
  String get unitRadians => 'Radianes';

  @override
  String get unitMilliRadians => 'Milirradianes';

  @override
  String get unitGradians => 'Gradianes';

  @override
  String get supportDialogDesc =>
      '¿Necesitas ayuda con ProCompass? Contáctanos en:';

  @override
  String get copyEmail => 'COPIAR CORREO';

  @override
  String get supportEmailCopied => 'Correo de soporte copiado.';

  @override
  String get shareAppText =>
      'Prueba ProCompass — brújula digital, nivel, clima en vivo y GPS.';

  @override
  String sensorsActiveSummary(int active, int total) {
    return '$active de $total sensores activos';
  }

  @override
  String get statusActive => 'Activo';

  @override
  String get statusChecking => 'Comprobando…';

  @override
  String get statusNoSignal => 'Sin señal';

  @override
  String get statusUnavailable => 'No disponible';

  @override
  String get statusError => 'Error';

  @override
  String get sensorCompassName => 'Sensor de brújula';

  @override
  String get sensorCompassDesc => 'Proporciona el norte magnético';

  @override
  String get sensorMagName => 'Magnetómetro';

  @override
  String get sensorMagDesc => 'Mide el campo magnético (μT)';

  @override
  String get sensorAccelName => 'Acelerómetro';

  @override
  String get sensorAccelDesc => 'Mide inclinación para el nivel';

  @override
  String get sensorGyroName => 'Giroscopio';

  @override
  String get sensorGyroDesc => 'Mide la velocidad de rotación angular';

  @override
  String get sensorLinearAccelName => 'Aceleración lineal';

  @override
  String get sensorLinearAccelDesc => 'Mide el movimiento sin gravedad';

  @override
  String get noSignalDetected => 'Sin señal detectada';

  @override
  String get notSupported => 'No compatible';

  @override
  String get waitingCalibration => 'Esperando calibración';

  @override
  String get rateTitle5 => '¡Muchas gracias! ⭐';

  @override
  String get rateTitle4 => '¡Excelente experiencia! ✨';

  @override
  String get rateTitle3 => '¡Bien! ¿Cómo mejorar? 💡';

  @override
  String get rateTitleLow => '¡Ayúdanos a mejorar! 🛠️';

  @override
  String get rateSubtitleHigh =>
      '¡Gracias por usar ProCompass! Cuéntanos qué te gusta más.';

  @override
  String get rateSubtitleLow => 'Valoramos tu opinión honesta.';

  @override
  String get rateWhatLiked => '¿Qué te gustó más?';

  @override
  String get rateWhatImprove => '¿Qué podemos mejorar?';

  @override
  String get rateCommentHint => '¿Algo más? (Opcional)';

  @override
  String get rateSubmitRating => 'ENVIAR CALIFICACIÓN';

  @override
  String get rateSubmitFeedback => 'ENVIAR OPINIÓN';

  @override
  String get rateMaybeLater => 'Más tarde';

  @override
  String get rateThankYou => '¡Gracias!';

  @override
  String get rateThankYouBody => '¡Gracias por compartir tus comentarios!';

  @override
  String get continueAction => 'CONTINUAR';
}
