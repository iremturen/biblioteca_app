part of '../book_detail_presentation_imports.dart';

class BookDetailReviews extends StatelessWidget {
  const BookDetailReviews({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BookDetailCubit, BookDetailState>(
        builder: (context, state) => BookDetailSection(
          title: AppStrings.bookDetailReviews,
          child: switch (state.reviewsStatus) {
            BookDetailReviewsStatus.initial ||
            BookDetailReviewsStatus.loading => Center(
              child: CustomLoading(
                model: CustomLoadingModel(
                  size: AppLoadingSize.small.value,
                  color: AppColors.primary,
                ),
              ),
            ),
            BookDetailReviewsStatus.failure => StatusMessage(
              message: state.reviewsErrorMessage ?? AppStrings.bookDetailFailed,
              onRetry: context.read<BookDetailCubit>().reloadReviews,
            ),
            BookDetailReviewsStatus.empty => const CustomText(
              model: CustomTextModel(
                text: AppStrings.profileReviewsEmpty,
                color: AppColors.warmGray,
              ),
            ),
            BookDetailReviewsStatus.success => BookReviewPostList(
              posts: state.reviews,
            ),
          },
        ),
      );
}
