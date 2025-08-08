import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class NativeBridge {
  static const MethodChannel _platform = MethodChannel('testingmodule/native');

  static Future<void> goBackToNative() async {
    try {
      await _platform.invokeMethod('goBack');
    } catch (e) {
      if (kDebugMode) {
        print('Error calling goBack: $e');
      }
    }
  }
}