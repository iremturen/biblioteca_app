import 'package:flutter/material.dart';

abstract final class DeviceSize {
  static Size screenSize(BuildContext context) =>
      MediaQuery.sizeOf(context);

  static double width(BuildContext context) =>
      screenSize(context).width;

  static double height(BuildContext context) =>
      screenSize(context).height;
}