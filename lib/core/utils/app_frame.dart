import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

abstract final class AppFrame {
  AppFrame._();

  static const textScaler = TextScaler.noScaling;
  static const showDebugBanner = false;

  static Future<void> lockPortrait() {
    return SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.portraitUp,
    ]);
  }

  static Widget lockTextScale({required Widget child}) {
    return Builder(
      builder: (context) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: textScaler),
          child: child,
        );
      },
    );
  }
}
