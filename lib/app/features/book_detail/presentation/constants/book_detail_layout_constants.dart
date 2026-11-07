part of '../book_detail_presentation_imports.dart';

abstract final class BookDetailLayoutConstants {
  BookDetailLayoutConstants._();

  static const double compactCoverWidth = 104;
  static const double compactCoverHeight = 156;

  static ({double coverWidth, double coverHeight, double spacing}) forWidth(
    double width,
  ) => width < DeviceSizeConstants.compactWidthBreakpoint
      ? (
          coverWidth: compactCoverWidth,
          coverHeight: compactCoverHeight,
          spacing: AppSpacing.small.value,
        )
      : (
          coverWidth: AppSizes.bookDetailCoverWidth,
          coverHeight: AppSizes.bookDetailCoverHeight,
          spacing: AppSpacing.large.value,
        );
}
