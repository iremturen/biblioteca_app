import 'package:flutter/material.dart';

import '../constants/device_size_constants.dart';

/// Ekran ölçülerini okuyup içerik ve menü genişliklerini hesaplar.
abstract final class DeviceSize {
  static Size screenSize(BuildContext context) => MediaQuery.sizeOf(context);

  static double width(BuildContext context) => screenSize(context).width;

  static double height(BuildContext context) => screenSize(context).height;

  static double contentWidth(BuildContext context) {
    final screenWidth = width(context);
    return screenWidth < DeviceSizeConstants.maxContentWidth
        ? screenWidth
        : DeviceSizeConstants.maxContentWidth;
  }

  static double bottomNavWidth(BuildContext context) {
    final screenWidth = width(context);
    final availableWidth =
        screenWidth - DeviceSizeConstants.bottomNavHorizontalInset;
    if (availableWidth <= 0) return screenWidth;
    return availableWidth < DeviceSizeConstants.maxBottomNavWidth
        ? availableWidth
        : DeviceSizeConstants.maxBottomNavWidth;
  }
}
