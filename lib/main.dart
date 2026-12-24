import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
import 'theme/app_colors.dart';
import 'l10n/app_localizations.dart';
import 'navigation/app_router.dart';
import 'data/settings/settings_repository.dart';
import 'data/sensor/heading_repository.dart';
import 'ui/compass/compass_view_model.dart';
import 'ui/weather/weather_view_model.dart';
import 'ui/settings/settings_screen.dart';
import 'ui/sensors/sensor_screen.dart';
import 'ui/splash/splash_screen.dart';
import 'ui/policy/privacy_policy_screen.dart';
import 'ui/policy/terms_conditions_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    if (kDebugMode) {
      debugPrint('FlutterError: ${details.exceptionAsString()}');
    }
  };

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.navBarBg,
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  // Initialize settings safely
  final settings = SettingsRepository();
  try {
    await settings.init();
  } catch (e) {
    debugPrint('Settings initialization fallback to defaults: $e');
  }

  runApp(ProCompassApp(settings: settings));
}

class ProCompassApp extends StatelessWidget {
  final SettingsRepository settings;

  const ProCompassApp({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider(
          create: (_) => CompassViewModel(
            headingRepository: HeadingRepository(),
            settings: settings,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => WeatherViewModel(),
        ),
      ],
      child: Consumer<SettingsRepository>(
        builder: (context, settings, _) {
          return MaterialApp(
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)?.appTitle ?? 'ProCompass',
            debugShowCheckedModeBanner: false,
            locale: settings.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.darkTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.dark,
            // Start at splash screen
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/home': (context) => const AppRouter(),
              '/settings': (context) => const SettingsScreen(),
              '/sensors': (context) => const SensorScreen(),
              '/privacy-policy': (context) => const PrivacyPolicyScreen(),
              '/terms-conditions': (context) => const TermsConditionsScreen(),
            },
          );
        },
      ),
    );
  }
}
