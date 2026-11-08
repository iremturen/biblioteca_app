part of '../common_widgets_imports.dart';

class BookReviewPostList extends StatelessWidget {
  const BookReviewPostList({super.key, required this.posts});

  final List<BookReviewPost> posts;

  @override
  Widget build(BuildContext context) => ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: posts.length,
    separatorBuilder: (context, index) =>
        SizedBox(height: AppSpacing.compact.value),
    itemBuilder: (context, index) {
      final post = posts[index];
      return BookReviewCard(
        book: LibraryBook(
          book: post.book,
          shelf: LibraryShelfStatus.finished,
          rating: post.rating,
          note: post.note,
        ),
        username: post.username,
        displayName: post.displayName,
        photoBytes: post.photoBytes,
      );
    },
  );
}
