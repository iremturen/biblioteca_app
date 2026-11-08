import 'dart:async';

import 'package:flutter/material.dart';

enum AppSnackBarType { info, success, error }

@immutable
class AppSnackBarNotice {
  const AppSnackBarNotice({
    required this.message,
    required this.type,
    required this.color,
    required this.icon,
  });

  final String message;
  final AppSnackBarType type;
  final Color color;
  final IconData icon;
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
