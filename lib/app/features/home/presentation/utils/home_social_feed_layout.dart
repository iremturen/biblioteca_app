part of '../home_presentation_imports.dart';

abstract final class HomeSocialFeedLayout {
  HomeSocialFeedLayout._();

  static double height(
    BuildContext context,
    List<BookReviewPost> posts, {
    required double cardWidth,
  }) {
    final noteWidth =
        (cardWidth -
                (AppSpacing.compact.value *
                    AppSizes.homeSocialFeedCardHorizontalInsetCount) -
                (AppSpacing.small.value *
                    AppSizes.homeSocialFeedCardHorizontalInsetCount))
            .clamp(1.0, cardWidth)
            .toDouble();
    final maxNoteHeight = posts
        .map((post) {
          final painter = TextPainter(
            text: TextSpan(
              text: (post.note ?? '').trim(),
              style: TextStyle(
                fontSize: AppFontSize.regular.value,
                height: AppSizes.reviewNoteLineHeight,
              ),
            ),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
          )..layout(maxWidth: noteWidth);
          return painter.height +
              AppSpacing.small.value *
                  AppSizes.homeSocialFeedNoteVerticalInsetCount;
        })
        .fold<double>(
          0,
          (height, noteHeight) => math.max(height, noteHeight).toDouble(),
        );

    return AppSizes.reviewCoverHeight +
        (AppFontSize.large.value * AppSizes.homeSocialFeedTitleLineCount) +
        (AppSpacing.compact.value *
            AppSizes.homeSocialFeedCardVerticalSpacingCount) +
        maxNoteHeight;
  }
}
