import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_opacity.dart';
import '../../../core/constants/app_spacing.dart';
import '../../features/library/domain/models/library_book.dart';
import '../../features/review/domain/models/book_review_post.dart';
import '../../features/review/domain/models/reader_profile_preview.dart';
import '../constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../models/book_review_card_data.dart';
import 'book_review_card_book_info.dart';
import 'book_review_card_sections.dart';

class BookReviewCard extends StatelessWidget {
  const BookReviewCard({
    super.key,
    required this.book,
    required this.username,
    required this.displayName,
    required this.photoBytes,
  });

  final LibraryBook book;
  final String username;
  final String displayName;
  final Uint8List? photoBytes;

  @override
  Widget build(BuildContext context) {
    final data = BookReviewCardData(
      book: book,
      username: username,
      displayName: displayName,
      photoBytes: photoBytes,
    );

    return Material(
      color: AppColors.white,
      elevation: AppSizes.reviewCardElevation,
      shadowColor: AppColors.charcoal.withValues(
        alpha: AppOpacity.subtle.value,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
        side: BorderSide(
          color: AppColors.borderGray.withValues(
            alpha: AppOpacity.strong.value,
          ),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.compact.value),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.compact.value,
          children: [
            BookReviewCardHeader(
              data: data,
              onTap: username.isEmpty
                  ? null
                  : () => context.push(
                      AppRoutes.readerProfile.replaceFirst(
                        ':username',
                        Uri.encodeComponent(username),
                      ),
                      extra: ReaderProfilePreview(
                        username: username,
                        displayName: displayName,
                        photoBytes: photoBytes,
                        reviews: [
                          BookReviewPost(
                            book: book.book,
                            username: username,
                            displayName: displayName,
                            photoBytes: photoBytes,
                            rating: book.rating,
                            note: book.note,
                          ),
                        ],
                      ),
                    ),
            ),
            BookReviewCardBookInfo(data: data),
            data.noteSection,
          ],
        ),
      ),
    );
  }
}
