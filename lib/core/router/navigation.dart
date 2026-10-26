import 'package:flutter/material.dart';

/*
 * A global navigation helper that allows page navigation without BuildContext.
 * The navigationKey must be assigned to MaterialApp.navigatorKey.
 */
final class Navigation {
  Navigation._();

  static final GlobalKey<NavigatorState> navigationKey =
      GlobalKey<NavigatorState>();

  static NavigatorState? get _navigator => navigationKey.currentState;

  static Future<T?>? push<T>({required Widget page}) =>
      _navigator?.push<T>(_route<T>(page));

  static void pop<T>([T? result]) => _navigator?.pop<T>(result);

  static Future<T?>? pushReplacement<T>({required Widget page}) =>
      _navigator?.pushReplacement<T, Object?>(_route<T>(page));

  static Future<T?>? pushAndRemoveAll<T>({required Widget page}) =>
      _navigator?.pushAndRemoveUntil<T>(_route<T>(page), (_) => false);

  static MaterialPageRoute<T> _route<T>(Widget page) =>
      MaterialPageRoute<T>(builder: (_) => page);
}
