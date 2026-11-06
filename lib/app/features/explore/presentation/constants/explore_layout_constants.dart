import '../../../../../core/constants/device_size_constants.dart';

abstract final class ExploreLayoutConstants {
  ExploreLayoutConstants._();

  static const int compactGridColumnCount = 1;
  static const int phoneGridColumnCount = 2;
  static const int tabletGridColumnCount = 3;
  static const int wideGridColumnCount = 4;
  static const int categoryBooksColumnCount = 3;

  static int categoryColumnCount({
    required double crossAxisExtent,
    required double viewportWidth,
  }) {
    if (crossAxisExtent >= DeviceSizeConstants.wideLayoutBreakpoint) {
      return wideGridColumnCount;
    }
    if (crossAxisExtent >= DeviceSizeConstants.tabletWidthBreakpoint) {
      return tabletGridColumnCount;
    }
    if (viewportWidth < DeviceSizeConstants.compactWidthBreakpoint) {
      return compactGridColumnCount;
    }
    return phoneGridColumnCount;
  }
}
