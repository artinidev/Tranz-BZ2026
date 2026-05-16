import 'package:flutter/foundation.dart';

class AppLogger {
  static void log(String message) {
    if (kDebugMode) {
      print("[APP_LOG]: $message");
    }
  }

  static void error(String message, [dynamic error]) {
    if (kDebugMode) {
      print("[APP_ERROR]: $message ${error ?? ''}");
    }
  }
}
