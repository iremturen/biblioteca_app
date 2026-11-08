import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import 'package:biblioteca/app/common/widgets/common_widgets_imports.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../review/domain/models/book_review_post.dart';

class CommunityReviewFeed extends StatelessWidget {
  const CommunityReviewFeed({super.key, required this.posts});

  final List<BookReviewPost> posts;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
    sliver: SliverList.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.compact.value),
          child: BookReviewCard(
            book: LibraryBook(
              book: post.book,
              shelf: LibraryShelfStatus.finished,
              rating: post.rating,
              note: post.note,
            ),
            username: post.username,
            displayName: post.displayName,
            photoBytes: post.photoBytes,
          ),
        );
      },
    ),
  );
}
