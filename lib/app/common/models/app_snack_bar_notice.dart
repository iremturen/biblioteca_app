import 'dart:async';

import 'package:flutter/foundation.dart';

enum AppSnackBarType { info, success, error }

@immutable
class AppSnackBarNotice {
  const AppSnackBarNotice({required this.message, required this.type});

  final String message;
  final AppSnackBarType type;
}

abstract interface class AppSnackBarHost {
  Stream<AppSnackBarNotice?> get snackBarStream;
  AppSnackBarNotice? get currentSnackBar;
  void showSnackBar(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  });
  void dismissSnackBar();
}
