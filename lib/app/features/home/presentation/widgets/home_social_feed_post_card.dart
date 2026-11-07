part of '../home_presentation_imports.dart';

class HomeSocialFeedPostCard extends StatelessWidget {
  const HomeSocialFeedPostCard({
    super.key,
    required this.post,
    required this.width,
  });

  final BookReviewPost post;
  final double width;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: SizedBox(
      width: width,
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
    ),
  );
}
