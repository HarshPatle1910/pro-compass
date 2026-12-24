import 'package:flutter/services.dart';

/// Platform bridge that toggles the OS screen wake lock ("Keep Screen On").
///
/// Android uses `WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON` and iOS uses
/// `UIApplication.shared.isIdleTimerDisabled`. Fails gracefully on platforms
/// without an implementation (e.g., unit tests, desktop).
class WakelockService {
  WakelockService._();

  static const MethodChannel _channel =
      MethodChannel('com.procompass.pro_compass/wakelock');

  /// Enables or disables keeping the device screen awake.
  static Future<void> setEnabled(bool enabled) async {
    try {
      await _channel.invokeMethod<void>('setEnabled', enabled);
    } on MissingPluginException {
      // Ignored on unsupported platforms / widget tests.
    } on PlatformException {
      // Ignored if the host window is temporarily unavailable.
    } catch (_) {
      // Ignored when no Flutter ServicesBinding is initialized (e.g., pure unit tests).
    }
  }
}
