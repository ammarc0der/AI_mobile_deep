import 'package:flutter/foundation.dart';

class AppConfig {
  // للموبايل الحقيقي، استبدلها بعنوان IP الكمبيوتر، مثال:
  // 'http://192.168.1.5:5001'
  static const String realDeviceBaseUrl = '';

  static String get baseUrl {
    if (realDeviceBaseUrl.isNotEmpty) {
      return realDeviceBaseUrl;
    }

    if (kIsWeb) {
      return 'http://localhost:5001';
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5001';
    }

    return 'http://127.0.0.1:5001';
  }

  static const Duration requestTimeout = Duration(seconds: 40);
}
