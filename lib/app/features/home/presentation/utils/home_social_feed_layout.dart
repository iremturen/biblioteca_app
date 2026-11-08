import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../review/domain/models/book_review_post.dart';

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
