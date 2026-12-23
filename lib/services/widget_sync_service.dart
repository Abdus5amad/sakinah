import 'dart:io';
import 'package:flutter/services.dart';

class WidgetSyncService {
  static const MethodChannel _channel =
      MethodChannel('com.abdussamad.sakinah/widget');

  static Future<void> syncDailyDua({
    required String title,
    required String arabic,
    required String translation,
    required String reference,
  }) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('updateWidget', {
        'title': title,
        'arabic': arabic,
        'translation': translation,
        'reference': reference,
      });
    } on PlatformException {
      // Safe no-op on devices or previews without the native channel attached.
    } on MissingPluginException {
      // Safe no-op during widget tests.
    }
  }
}
