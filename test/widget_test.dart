import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pro_compass/components/rate_us_dialog.dart';
import 'package:pro_compass/data/sensor/heading_repository.dart';
import 'package:pro_compass/data/settings/settings_repository.dart';
import 'package:pro_compass/data/weather/weather_service.dart';
import 'package:pro_compass/domain/model/weather_data.dart';
import 'package:pro_compass/l10n/app_localizations.dart';
import 'package:pro_compass/navigation/app_router.dart';
import 'package:pro_compass/theme/app_theme.dart';
import 'package:pro_compass/ui/compass/compass_view_model.dart';
import 'package:pro_compass/ui/policy/privacy_policy_screen.dart';
import 'package:pro_compass/ui/policy/terms_conditions_screen.dart';
import 'package:pro_compass/ui/sensors/sensor_screen.dart';
import 'package:pro_compass/ui/settings/settings_screen.dart';
import 'package:pro_compass/ui/splash/splash_screen.dart';
import 'package:pro_compass/ui/weather/city_search_screen.dart';
import 'package:pro_compass/ui/weather/weather_screen.dart';
import 'package:pro_compass/ui/weather/weather_view_model.dart';

class _FailingSearchWeatherService extends MockWeatherService {
  bool failWeather = false;
  bool failSearch = true;

  @override
  Future<WeatherData> getCurrentWeather(double lat, double lon,
      {String? cityName}) async {
    if (failWeather) throw Exception('offline');
    return super.getCurrentWeather(lat, lon, cityName: cityName);
  }

  @override
  Future<List<CitySearchResult>> searchCities(String query) async {
    if (failSearch) throw Exception('search offline');
    return super.searchCities(query);
  }
}

Widget buildTestApp(
  SettingsRepository settings, {
  WeatherService? weatherService,
  Widget? home,
}) {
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
        create: (_) => WeatherViewModel(
          service: weatherService ?? MockWeatherService(),
        ),
      ),
    ],
    child: Consumer<SettingsRepository>(
      builder: (context, s, _) => MaterialApp(
        title: 'ProCompass',
        debugShowCheckedModeBanner: false,
        locale: s.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.darkTheme,
        home: home ?? const AppRouter(),
        routes: {
          '/home': (_) => const AppRouter(),
          '/settings': (_) => const SettingsScreen(),
          '/sensors': (_) => const SensorScreen(),
          '/privacy-policy': (_) => const PrivacyPolicyScreen(),
          '/terms-conditions': (_) => const TermsConditionsScreen(),
        },
      ),
    ),
  );
}

Future<SettingsRepository> _createSettings() async {
  SharedPreferences.setMockInitialValues({});
  final settings = SettingsRepository();
  await settings.init();
  return settings;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    // Stub Geolocator channel so widget tests run deterministically without GPS hardware.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('flutter.baseflow.com/geolocator'),
      (call) async {
        if (call.method == 'checkPermission' ||
            call.method == 'requestPermission') {
          return 0; // LocationPermission.denied
        }
        if (call.method == 'isLocationServiceEnabled') {
          return false;
        }
        return null;
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('flutter.baseflow.com/geolocator'),
      null,
    );
  });
  testWidgets('App navigation & tabs work cleanly without state loss',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    await tester.pumpWidget(buildTestApp(settings));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Smart Compass'), findsOneWidget);
    expect(find.text('Compass'), findsOneWidget);
    expect(find.text('Level'), findsOneWidget);
    expect(find.text('Weather'), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Ad Space • ProCompass'), findsNothing);

    await tester.tap(find.text('Level'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('TOTAL TILT'), findsOneWidget);

    await tester.tap(find.text('Weather'));
    await tester.pumpAndSettle();
    expect(find.text('Live Weather'), findsOneWidget);
    expect(find.text('DETAILS'), findsOneWidget);

    await tester.tap(find.text('Location'));
    await tester.pumpAndSettle();
    expect(find.text('Live Location'), findsOneWidget);
  });

  testWidgets('WeatherScreen shows inline error banner with Retry on refresh failure',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    final service = _FailingSearchWeatherService();
    final vm = WeatherViewModel(service: service);

    await vm.selectCity(const CitySearchResult(
      name: 'London',
      region: 'England',
      country: 'United Kingdom',
      latitude: 51.5074,
      longitude: -0.1278,
    ));
    service.failWeather = true;
    await vm.refreshWeather();

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider(create: (_) => vm),
      ],
      child: MaterialApp(
        theme: AppTheme.darkTheme,
        home: const Scaffold(body: WeatherScreen()),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.textContaining('Unable to update weather data'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('Drawer omits Remove Ads & dead items and shows clean branding',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    await tester.pumpWidget(buildTestApp(settings));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();

    expect(find.text('PROCOMPASS'), findsOneWidget);
    expect(find.text('Remove Ads'), findsNothing);
    expect(find.text('PREMIUM'), findsNothing);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Sensor Status'), findsOneWidget);
    expect(find.text('Share with friends'), findsOneWidget);
    expect(find.text('Customer Support'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Terms & Conditions'), findsOneWidget);
  });

  testWidgets('Settings omits Remove Ads & Theme, fixes gradian example, opens support',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    await tester.pumpWidget(buildTestApp(settings, home: const SettingsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Ad-free version'), findsNothing);
    expect(find.text('Buy Now'), findsNothing);
    expect(find.text('Theme'), findsNothing);

    // Check Angle Unit dialog has accurate gradian example (303.3 gon for 273.0 deg)
    await tester.tap(find.text('Angle Unit'));
    await tester.pumpAndSettle();
    expect(find.textContaining('303.3 gon'), findsOneWidget);
    expect(find.textContaining('400 gon'), findsNothing);
    await tester.tap(find.text('CANCEL'));
    await tester.pumpAndSettle();

    // Check Customer Support dialog opens
    await tester.ensureVisible(find.text('Customer Support'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Customer Support'));
    await tester.pumpAndSettle();
    expect(find.text('harshpatle1929@gmail.com'), findsOneWidget);
    await tester.tap(find.text('CLOSE'));
    await tester.pumpAndSettle();
  });

  testWidgets('RateUsDialog shows honest submit button and confirmation view',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    await tester.pumpWidget(buildTestApp(
      settings,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => RateUsDialog.show(context),
              child: const Text('OPEN'),
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('OPEN'));
    await tester.pumpAndSettle();
    expect(find.text('SUBMIT RATING'), findsOneWidget);
    expect(find.text('RATE ON PLAY STORE'), findsNothing);

    await tester.ensureVisible(find.text('SUBMIT RATING'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SUBMIT RATING'));
    await tester.pumpAndSettle();
    expect(find.text('Thank You!'), findsOneWidget);
  });

  testWidgets('CitySearchScreen handles network error with Retry button',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    final service = _FailingSearchWeatherService();
    await tester.pumpWidget(buildTestApp(
      settings,
      weatherService: service,
      home: const CitySearchScreen(),
    ));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'London');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.textContaining('Unable to search cities'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('SplashScreen disposes cleanly mid-animation',
      (WidgetTester tester) async {
    final settings = await _createSettings();
    await tester.pumpWidget(buildTestApp(settings, home: const SplashScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 2500));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Compact 320x568 viewport renders Compass and Level without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = await _createSettings();
    await tester.pumpWidget(buildTestApp(settings));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Level'));
    await tester.pump(const Duration(milliseconds: 300));
    final levelErr = tester.takeException();
    expect(levelErr, isNull, reason: levelErr is FlutterError ? levelErr.toStringDeep() : '$levelErr');

    await tester.tap(find.text('Weather'));
    await tester.pumpAndSettle();
    final weatherErr = tester.takeException();
    expect(weatherErr, isNull, reason: weatherErr is FlutterError ? weatherErr.toStringDeep() : '$weatherErr');
  });
}
