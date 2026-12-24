import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pro_compass/data/settings/settings_repository.dart';
import 'package:pro_compass/l10n/app_localizations.dart';
import 'package:pro_compass/theme/app_theme.dart';
import 'package:pro_compass/ui/settings/settings_screen.dart';

void main() {
  group('AppLanguage & AppLocalizations', () {
    test('All 12 requested and additional locales are supported and load cleanly', () async {
      const expectedCodes = [
        'en',
        'hi',
        'de',
        'ta',
        'te',
        'pa',
        'gu',
        'ur',
        'es',
        'fr',
        'ar',
        'mr',
      ];

      final supportedCodes =
          AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
      expect(supportedCodes, containsAll(expectedCodes));
      expect(AppLanguage.supported.length, 13); // System Default + 12 languages

      for (final code in expectedCodes) {
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        expect(l10n.navCompass, isNotEmpty, reason: 'navCompass empty for $code');
        expect(l10n.titleSettings, isNotEmpty, reason: 'titleSettings empty for $code');
        expect(l10n.perfectlyLevel, isNotEmpty, reason: 'perfectlyLevel empty for $code');
        expect(l10n.languageSetting, isNotEmpty, reason: 'languageSetting empty for $code');
        expect(l10n.sensorsActiveSummary(3, 5), contains('3'));
      }
    });

    test('SettingsRepository persists languageCode and resets invalid codes', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SettingsRepository();
      await repo.init();

      expect(repo.languageCode, '');
      expect(repo.locale, isNull);

      repo.languageCode = 'hi';
      expect(repo.languageCode, 'hi');
      expect(repo.locale, const Locale('hi'));

      final reloaded = SettingsRepository();
      await reloaded.init();
      expect(reloaded.languageCode, 'hi');

      reloaded.languageCode = 'invalid-code';
      expect(reloaded.languageCode, '');
      expect(reloaded.locale, isNull);
    });
  });

  group('SettingsScreen Language Switching & RTL', () {
    Widget buildLocalizedSettings(SettingsRepository settings) {
      return ChangeNotifierProvider.value(
        value: settings,
        child: Consumer<SettingsRepository>(
          builder: (context, s, _) => MaterialApp(
            locale: s.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.darkTheme,
            home: const SettingsScreen(),
          ),
        ),
      );
    }

    testWidgets('Switches live from English to Hindi via Language picker dialog',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsRepository();
      await settings.init();

      await tester.pumpWidget(buildLocalizedSettings(settings));
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);

      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('हिन्दी'));
      await tester.pumpAndSettle();

      expect(settings.languageCode, 'hi');
      expect(find.text('सेटिंग्स'), findsOneWidget);
      expect(find.text('भाषा'), findsOneWidget);
    });

    testWidgets('Applies RTL directionality for Urdu and Arabic',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({'languageCode': 'ur'});
      final settings = SettingsRepository();
      await settings.init();

      await tester.pumpWidget(buildLocalizedSettings(settings));
      await tester.pumpAndSettle();

      expect(find.text('ترتیبات'), findsOneWidget);
      final urContext = tester.element(find.text('ترتیبات'));
      expect(Directionality.of(urContext), TextDirection.rtl);

      settings.languageCode = 'ar';
      await tester.pumpAndSettle();

      expect(find.text('الإعدادات'), findsOneWidget);
      final arContext = tester.element(find.text('الإعدادات'));
      expect(Directionality.of(arContext), TextDirection.rtl);
    });
  });
}
