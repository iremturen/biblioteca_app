part of '../book_detail_presentation_imports.dart';

class BookDetailReviews extends StatelessWidget {
  const BookDetailReviews({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BookDetailCubit, BookDetailState>(
        builder: (context, state) {
          final cubit = context.read<BookDetailCubit>();
          return BookDetailSection(
            title: AppStrings.bookDetailReviews,
            child: IndexedStack(
              index: cubit.reviewsContentIndex,
              children: [
                Center(
                  child: CustomLoading(
                    model: CustomLoadingModel(
                      size: AppLoadingSize.small.value,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                StatusMessage(
                  message:
                      state.reviewsErrorMessage ?? AppStrings.bookDetailFailed,
                  onRetry: context.read<BookDetailCubit>().reloadReviews,
                ),
                const CustomText(
                  model: CustomTextModel(
                    text: AppStrings.profileReviewsEmpty,
                    color: AppColors.warmGray,
                  ),
                ),
                BookReviewPostList(posts: state.reviews),
              ],
            ),
          );
        },
      );
}
