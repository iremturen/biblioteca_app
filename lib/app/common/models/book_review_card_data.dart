import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/models/custom_icon_model.dart';
import '../../../core/widgets/custom_icon.dart';
import '../../features/library/domain/models/library_book.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

enum BookReviewCardDensity { regular, compact }

class BookReviewCardData {
  BookReviewCardData({
    required this.book,
    required String username,
    required String displayName,
    required Uint8List? photoBytes,
    this.density = BookReviewCardDensity.regular,
  }) : primaryName = displayName.isEmpty ? '@$username' : displayName,
       secondaryName = displayName.isNotEmpty && username.isNotEmpty
           ? '@$username'
           : '',
       avatarImage = photoBytes == null || photoBytes.isEmpty
           ? null
           : MemoryImage(photoBytes),
       authorName = book.book.authorNames.isEmpty
           ? AppStrings.exploreUnknownAuthor
           : book.book.authorNames.join(', '),
       stars = List.generate(
         5,
         (index) => CustomIcon(
           model: CustomIconModel(
             icon: index < (book.rating ?? 0)
                 ? Icons.star_rounded
                 : Icons.star_outline_rounded,
             size: AppFontSize.large.value,
             color: AppColors.mustardGold,
           ),
         ),
       ),
       noteSection = _noteSection((book.note ?? '').trim(), density);

  final LibraryBook book;
  final BookReviewCardDensity density;
  final String primaryName;
  final String secondaryName;
  final ImageProvider? avatarImage;
  final String authorName;
  final List<Widget> stars;
  final Widget noteSection;

  double get padding => density == BookReviewCardDensity.compact
      ? AppSpacing.small.value
      : AppSpacing.compact.value;

  double get spacing => density == BookReviewCardDensity.compact
      ? AppSpacing.tiny.value
      : AppSpacing.compact.value;

  double get avatarRadius => density == BookReviewCardDensity.compact
      ? AppFontSize.medium.value
      : AppFontSize.large.value;

  double get coverWidth =>
      density == BookReviewCardDensity.compact ? 42 : AppSizes.reviewCoverWidth;

  double get coverHeight => density == BookReviewCardDensity.compact
      ? 60
      : AppSizes.reviewCoverHeight;

  double get titleFontSize => density == BookReviewCardDensity.compact
      ? AppFontSize.regular.value
      : AppFontSize.medium.value;

  static Widget _noteSection(String note, BookReviewCardDensity density) {
    if (note.isEmpty) return const SizedBox.shrink();
    final compact = density == BookReviewCardDensity.compact;
    return Padding(
      padding: EdgeInsets.all(
        compact ? AppSpacing.tiny.value : AppSpacing.small.value,
      ),
      child: CustomText(
        model: CustomTextModel(
          text: note,
          fontSize: compact
              ? AppFontSize.small.value
              : AppFontSize.regular.value,
          style: const TextStyle(height: AppSizes.reviewNoteLineHeight),
        ),
      ),
    );
  }
}
