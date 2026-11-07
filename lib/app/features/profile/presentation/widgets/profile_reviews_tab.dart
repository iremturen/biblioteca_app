import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/book_review_card.dart';
import '../../../library/domain/models/library_book.dart';

class ProfileReviewsTab extends StatelessWidget {
  const ProfileReviewsTab({
    super.key,
    required this.books,
    required this.username,
    required this.displayName,
    required this.photoBytes,
  });

  final List<LibraryBook> books;
  final String username;
  final String displayName;
  final Uint8List? photoBytes;

  @override
  Widget build(BuildContext context) {
    final content = <bool, Widget>{
      true: const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.profileReviewsEmpty,
              color: AppColors.warmGray,
            ),
          ),
        ),
      ),
      false: SliverPadding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.large.value,
          AppSpacing.medium.value,
          AppSpacing.large.value,
          AppSizes.navBarContentClearance +
              MediaQuery.viewPaddingOf(context).bottom,
        ),
        sliver: SliverList.separated(
          itemCount: books.length,
          separatorBuilder: (_, _) =>
              SizedBox(height: AppSpacing.compact.value),
          itemBuilder: (context, index) => _ReviewTile(
            book: books[index],
            username: username,
            displayName: displayName,
            photoBytes: photoBytes,
          ),
        ),
      ),
    }[books.isEmpty]!;

    return CustomScrollView(
      key: const PageStorageKey('profile-reviews'),
      slivers: [
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        content,
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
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
  Widget build(BuildContext context) => BookReviewCard(
    book: book,
    username: username,
    displayName: displayName,
    photoBytes: photoBytes,
  );
}
