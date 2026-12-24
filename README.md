<p align="center">
  <img src="store_assets/app_icon_512x512.png" alt="ProCompass App Icon" width="128" height="128" />
</p>

<h1 align="center">ProCompass</h1>

<p align="center">
  <strong>Accurate &amp; Digital — Ad-Free Compass, Dual-Axis Spirit Level, Live Weather &amp; GPS Toolkit</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Dart%20%5E3.11.4-00BCD4?style=flat-square&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Version-1.0.0%2B1-1E1E35?style=flat-square" alt="Version 1.0.0+1" />
  <img src="https://img.shields.io/badge/Ads-None%20(Ad--Free)-4CAF50?style=flat-square" alt="Ad-Free" />
  <img src="https://img.shields.io/badge/Languages-12%20(incl.%20RTL)-2196F3?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/Tests-27%20Passing-4CAF50?style=flat-square" alt="Tests Passing" />
</p>

<p align="center">
  <img src="store_assets/feature_graphic_1024x500.png" alt="ProCompass Feature Graphic" width="100%" />
</p>

---

## Promo Video

Watch the 20-second `1920×1080` (`30 fps`, H.264 + stereo AAC audio) launch reel showcasing **7 Compass Modes**, **Dual-Axis Spirit Level**, **Live Weather & GPS**, and **12 Languages with RTL support**:

<p align="center">
  <a href="brag-output/brag.mp4">
    <img src="brag-output/brag.jpg" alt="ProCompass Promo Video Thumbnail — Click to open brag.mp4" width="100%" />
  </a>
</p>

<video src="brag-output/brag.mp4" poster="brag-output/brag.jpg" controls width="100%">
  Your viewer does not support inline HTML5 video — open <a href="brag-output/brag.mp4">brag-output/brag.mp4</a> directly.
</video>

- **Video file:** [brag-output/brag.mp4](brag-output/brag.mp4) (`6.6 MB`, `1920×1080`, `30 fps`, `120 BPM` beat-synced music & SFX)
- **Poster thumbnail:** [brag-output/brag.jpg](brag-output/brag.jpg)
- **Share copy:** [brag-output/share-copy.txt](brag-output/share-copy.txt)
- **Storyboard:** [brag-output/brag-plan.md](brag-output/brag-plan.md)

---

## Screenshots

<table>
  <tr>
    <td align="center" width="33%">
      <img src="store_assets/screenshots/01_smart_compass.png" alt="Precision Smart Compass (Standard Mode)" width="100%" />
      <br /><strong>1. Smart Compass</strong>
      <br /><sub>Standard dark dial, 8-point star rose, magnetic field (μT) &amp; accuracy badge</sub>
    </td>
    <td align="center" width="33%">
      <img src="store_assets/screenshots/02_map_satellite_compass.png" alt="7 Specialized Compass Modes (Map Mode)" width="100%" />
      <br /><strong>2. 7 Compass Modes</strong>
      <br /><sub>Translucent Map &amp; Satellite overlays with live compass dial</sub>
    </td>
    <td align="center" width="33%">
      <img src="store_assets/screenshots/03_night_digital_modes.png" alt="Day & Night Compass Modes" width="100%" />
      <br /><strong>3. Night, Digital &amp; Telescope</strong>
      <br /><sub>Low-glare red Night mode, bold Digital arrow &amp; high-contrast Telescope dial</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="store_assets/screenshots/04_spirit_level.png" alt="Dual-Axis Spirit Level" width="100%" />
      <br /><strong>4. Dual-Axis Spirit Level</strong>
      <br /><sub>Pitch, roll, total tilt &amp; haptic lock when perfectly level</sub>
    </td>
    <td align="center" width="33%">
      <img src="store_assets/screenshots/05_live_weather.png" alt="Live Weather & Forecast" width="100%" />
      <br /><strong>5. Live Weather &amp; Forecast</strong>
      <br /><sub>6-card details grid, 24-hour curve, 7-day forecast &amp; solar arc</sub>
    </td>
    <td align="center" width="33%">
      <img src="store_assets/screenshots/06_gps_location_formats.png" alt="Live GPS & Pro Coordinate Formats" width="100%" />
      <br /><strong>6. Live GPS &amp; Pro Formats</strong>
      <br /><sub>OpenStreetMap pin, altitude, speed &amp; DD/DMS/DDM/UTM/MGRS formats</sub>
    </td>
  </tr>
</table>

---

## Features

### 7 Specialized Compass Modes
- **Standard:** Classic dark dial with 360° ticks, cardinal markers, and an 8-point star rose.
- **Digital:** Bold red directional arrow for quick heading checks.
- **Telescope:** High-contrast white-on-black sighting dial.
- **Night:** Low-glare red-on-black display for dark environments.
- **Camera:** Transparent compass ring and center reticle overlaid on your live camera feed.
- **Map:** Live OpenStreetMap tiles paired with a translucent compass overlay.
- **Satellite:** Live Esri World Imagery satellite tiles centered on your GPS position.

### Real-Time Sensor Diagnostics & Calibration
- Live magnetic field strength readout in **microtesla (μT)**.
- Color-coded accuracy badge (**High**, **Medium**, **Low**, **Unreliable**) with a dismissible figure-8 calibration banner.
- Device tilt guidance overlay (`DeviceOrientationIndicator`) that automatically pauses its pulse animation when flat.
- Dedicated **Sensor Status** inspector that probes real hardware sensors via `sensors_plus` and `flutter_compass` (Compass/Heading, Magnetometer, Accelerometer, Gyroscope, Linear Acceleration).

### Dual-Axis Spirit Level (Inclinometer)
- Smooth 2D circular bubble level with crosshairs and color-coded status (green / amber / red).
- Live **Pitch**, **Roll**, and combined **Total Tilt** readouts using your selected angle unit.
- **"Perfectly Level!"** visual confirmation with optional haptic vibration when within `±1.5°`.
- Responsive `LayoutBuilder` sizing with graceful fallback and Retry if no accelerometer is available.

### Live Weather & Forecasts
- Powered by the **Open-Meteo API** (no API key required) using foreground GPS or manual city search.
- Current conditions, feels-like temperature, humidity, wind speed, pressure (hPa), UV index, and daily min/max.
- Interactive **24-hour temperature chart** (`fl_chart`), hourly strip, **multi-day forecast** with detailed daily metrics (including precipitation probability and outdoor recommendations), and a **Sunrise & Sunset solar arc**.
- Inline error banner with **Retry** when refreshes fail while cached data is displayed.

### Live GPS Location & Pro Formats
- Interactive OpenStreetMap view with zoom controls, recenter toggle, pulsing GPS marker, and accuracy indicator (**Excellent** / **Good** / **Weak**).
- Displays **Coordinates / Grid Ref**, **Altitude** (m & ft), **Speed** (km/h), and **Heading**.
- One-tap **Copy**, **Share**, and **Share Pin** (OpenStreetMap link).
- **5 Coordinate Formats:** `DD`, `DMS`, `DDM`, `UTM`, `MGRS` (with proper 60-second / 60-minute carry rollover).
- **4 Angle Units:** Degrees (`deg`), Radians (`rad`), Milli Radians (`mil`), Gradians (`gon`).

### Usability, Performance & Privacy
- **100% Ad-Free:** No AdMob, no ad SDKs, no trackers, no accounts, and no developer-operated cloud servers.
- **Native Keep Screen On Toggle:** Persisted setting backed by a zero-dependency platform `MethodChannel` (`com.procompass.pro_compass/wakelock`) using `FLAG_KEEP_SCREEN_ON` on Android and `isIdleTimerDisabled` on iOS.
- **Vibration Control:** Global haptic toggle honored across navigation, level lock, compass buttons, and dialogs.
- **Lazy Tab Mounting:** Tabs stay alive inside `IndexedStack` once visited without triggering GPS prompts or map tile requests on app launch.
- **Built-in Utilities:** Share with friends, Customer Support dialog (copyable email), Rate Us feedback dialog, Privacy Policy, and Terms & Conditions.

---

## Localization (12 Languages + RTL)

Built with Flutter's `flutter_localizations` + `intl` `.arb` code generation (`l10n.yaml` + `lib/l10n/` — 201 validated keys per locale), selectable live from **Settings → Language** or the navigation drawer with **System Default** support:

| Language | Native Name | Locale Code | Direction |
| :--- | :--- | :---: | :---: |
| English | English | `en` | LTR |
| Hindi | हिन्दी | `hi` | LTR |
| German | Deutsch | `de` | LTR |
| Tamil | தமிழ் | `ta` | LTR |
| Telugu | తెలుగు | `te` | LTR |
| Punjabi | ਪੰਜਾਬੀ | `pa` | LTR |
| Gujarati | ગુજરાતી | `gu` | LTR |
| Urdu | اردو | `ur` | **RTL** |
| Spanish | Español | `es` | LTR |
| French | Français | `fr` | LTR |
| Arabic | العربية | `ar` | **RTL** |
| Marathi | मराठी | `mr` | LTR |

---

## Privacy & Permissions

- **No Ads / No Tracking:** Contains no advertising SDKs or analytics trackers.
- **Foreground Permissions Only:** `CAMERA` (Camera mode), `ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION` (foreground compass, maps, GPS & weather), `VIBRATE`, `WAKE_LOCK`, and `INTERNET`.
- **Third-Party Data Services:** Approximate coordinates are sent only to **Open-Meteo** (weather forecasts) and **OpenStreetMap / Esri World Imagery** (map & satellite tiles) while using those features.
- **Standalone Privacy Policy HTML:** [store_assets/privacy_policy.html](store_assets/privacy_policy.html) (ready to host on GitHub Pages, Google Sites, or Firebase Hosting for Google Play).
- **Contact:** `harshpatle1929@gmail.com`

---

## Project Structure

```text
pro_compass/
├── android/
│   └── app/src/main/
│       ├── AndroidManifest.xml          # App label "ProCompass", foreground permissions
│       └── kotlin/com/procompass/pro_compass/
│           └── MainActivity.kt          # Native FLAG_KEEP_SCREEN_ON MethodChannel
├── ios/
│   └── Runner/
│       ├── AppDelegate.swift            # Native isIdleTimerDisabled MethodChannel
│       └── Info.plist                   # Usage descriptions & 12 CFBundleLocalizations
├── lib/
│   ├── main.dart                        # Entry point, Provider wiring, l10n delegates
│   ├── components/                      # AppTopBar, ModeSelector, MetricRow, AppActions, RateUsDialog
│   ├── data/
│   │   ├── sensor/                      # CompassSensorService, HeadingRepository
│   │   ├── settings/                    # SettingsRepository, AppLanguage, WakelockService
│   │   └── weather/                     # RealWeatherService (Open-Meteo) & MockWeatherService
│   ├── domain/model/                    # CompassData, LocationData, WeatherData
│   ├── l10n/                            # 12 ARB files + generated AppLocalizations classes
│   ├── navigation/                      # AppRouter (lazy IndexedStack), AppDrawer
│   ├── theme/                           # AppColors, AppTheme (dark navy & cyan palette)
│   └── ui/
│       ├── splash/                      # Animated SplashScreen
│       ├── compass/                     # CompassScreen, CompassViewModel, CompassPainter & 7 mode widgets
│       ├── level/                       # Dual-axis LevelScreen
│       ├── weather/                     # WeatherScreen, WeatherViewModel, CitySearchScreen, DailyForecastDetailScreen
│       ├── location/                    # Live GPS LocationScreen
│       ├── sensors/                     # Live hardware SensorScreen
│       ├── settings/                    # SettingsScreen
│       └── policy/                      # PrivacyPolicyScreen, TermsConditionsScreen
├── store_assets/
│   ├── app_icon_512x512.png             # Full-bleed Play Store icon (512×512)
│   ├── feature_graphic_1024x500.png     # Play Store feature graphic (1024×500)
│   ├── privacy_policy.html              # Ready-to-host standalone Privacy Policy page
│   ├── store_listing.md                 # Title, short/long descriptions & v1.0.0 release notes
│   └── screenshots/                     # 6 portrait screenshots (1080×1920, 24-bit RGB PNG)
├── brag-output/
│   ├── brag.mp4                         # 1920×1080 30 fps promo video
│   ├── brag.jpg                         # Poster thumbnail
│   ├── brag-plan.md                     # Storyboard & beat sheet
│   └── share-copy.txt                   # Post-ready social caption
├── test/
│   ├── compass_model_test.dart          # CompassData & LocationData edge cases
│   ├── localization_test.dart           # All 12 locales, live switch & RTL tests
│   ├── settings_repository_test.dart    # Persistence, clamping, conversions, rollover & wakelock
│   ├── weather_service_test.dart        # Open-Meteo parsing & error handling
│   └── widget_test.dart                 # Navigation, drawer, settings, dialogs, errors & 320×568 layout
├── l10n.yaml                            # Flutter localization config
└── pubspec.yaml                         # Dependencies & assets (v1.0.0+1)
```

---

## Getting Started

### Prerequisites
- Flutter SDK (Dart `^3.11.4`)
- Android Studio / Xcode for device builds

### Install & Run
```bash
flutter pub get
flutter run
```

> `flutter pub get` automatically regenerates `lib/l10n/app_localizations*.dart` from `lib/l10n/app_*.arb`.

### Static Analysis & Tests
```bash
flutter analyze
flutter test
```

Latest verified status: **`flutter analyze` — 0 errors/warnings**, **`flutter test` — 27/27 tests passing** (unit, service, localization/RTL, and widget/layout overflow tests).

### Adding a New Language
1. Add `lib/l10n/app_<code>.arb` matching all 201 keys in [lib/l10n/app_en.arb](lib/l10n/app_en.arb).
2. Add an entry to `AppLanguage.supported` in [lib/data/settings/settings_repository.dart](lib/data/settings/settings_repository.dart).
3. Add `<code>` to `CFBundleLocalizations` in [ios/Runner/Info.plist](ios/Runner/Info.plist).
4. Run `flutter pub get`.

---

## Google Play Release Checklist

- **Store Assets Ready:**
  - App Icon (`512×512`): [store_assets/app_icon_512x512.png](store_assets/app_icon_512x512.png)
  - Feature Graphic (`1024×500`): [store_assets/feature_graphic_1024x500.png](store_assets/feature_graphic_1024x500.png)
  - Phone Screenshots (`1080×1920`, ×6): `store_assets/screenshots/`
  - Listing Copy: [store_assets/store_listing.md](store_assets/store_listing.md)
  - Promo Video (`1920×1080`): [brag-output/brag.mp4](brag-output/brag.mp4)
- **Before Uploading Production `.aab`:**
  1. Configure a production upload keystore in [android/app/build.gradle.kts](android/app/build.gradle.kts) (currently configured with debug signing).
  2. Host [store_assets/privacy_policy.html](store_assets/privacy_policy.html) on a public HTTPS URL (e.g., GitHub Pages, Google Sites, or Firebase Hosting) and submit that URL in Play Console.
  3. In Play Console **App content**, select **No ads**, and declare foreground **Location** sent transitively to Open-Meteo and map tile providers (OpenStreetMap/Esri).
  4. Verify compass calibration, camera overlay, live GPS, and the `Keep Screen On` toggle on physical Android/iOS hardware.
