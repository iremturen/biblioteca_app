part of '../home_presentation_imports.dart';

double _homeReviewFeedHeight(BuildContext context, List<BookReviewPost> posts) {
  const cardWidth = 300.0;
  final noteWidth =
      cardWidth - (AppSpacing.compact.value * 2) - (AppSpacing.small.value * 2);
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
        return painter.height + AppSpacing.small.value * 2;
      })
      .fold<double>(
        0,
        (height, noteHeight) => math.max(height, noteHeight).toDouble(),
      );
  final cardContentHeight =
      AppSizes.reviewCoverHeight +
      (AppFontSize.large.value * 2) +
      (AppSpacing.compact.value * 4);
  return cardContentHeight + maxNoteHeight;
}

class HomeSocialFeedSection extends StatefulWidget {
  const HomeSocialFeedSection({super.key});

  @override
  State<HomeSocialFeedSection> createState() => _HomeSocialFeedSectionState();
}

class _HomeSocialFeedSectionState extends State<HomeSocialFeedSection> {
  late Stream<List<BookReviewPost>> _posts;

  @override
  void initState() {
    super.initState();
    _posts = context.read<ReviewCubit>().watchReviewFeed();
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<List<BookReviewPost>>(
    stream: _posts,
    builder: (context, snapshot) {
      final posts = (snapshot.data ?? const <BookReviewPost>[])
          .take(3)
          .toList(growable: false);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.small.value,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomText(
                  model: CustomTextModel(
                    text: AppStrings.homeSocialFeedTitle,
                    fontSize: AppFontSize.large.value,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.community),
                child: const Text(AppStrings.homeSocialFeedMore),
              ),
            ],
          ),
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData)
            const LinearProgressIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.softSage,
            )
          else if (posts.isEmpty)
            snapshot.hasError
                ? StatusMessage(
                    message: snapshot.error.toString(),
                    onRetry: () => setState(() {
                      _posts = context.read<ReviewCubit>().watchReviewFeed();
                    }),
                  )
                : const CustomText(
                    model: CustomTextModel(
                      text: AppStrings.reviewFeedEmpty,
                      color: AppColors.warmGray,
                    ),
                  )
          else
            SizedBox(
              height: _homeReviewFeedHeight(context, posts),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: posts.length,
                separatorBuilder: (context, index) =>
                    SizedBox(width: AppSpacing.medium.value),
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return Align(
                    alignment: Alignment.topCenter,
                    child: SizedBox(
                      width: 300,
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
                },
              ),
            ),
        ],
      );
    },
  );
}
