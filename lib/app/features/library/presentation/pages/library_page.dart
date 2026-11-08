part of '../library_presentation_imports.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LibraryCubit, LibraryState>(
      builder: (context, state) =>
          BlocSelector<
            ReviewCubit,
            ReviewState,
            ({bool isSaving, String? errorMessage})
          >(
            selector: (reviewState) => (
              isSaving: reviewState.isSaving,
              errorMessage: reviewState.errorMessage,
            ),
            builder: (context, reviewStatus) {
              final libraryCubit = context.read<LibraryCubit>();
              final reviewActions = LibraryReviewActions(
                libraryCubit: libraryCubit,
                reviewCubit: context.read<ReviewCubit>(),
              );

              return CustomScaffold(
                constrainBody: true,
                backgroundColor: AppColors.background,
                appBar: const CustomAppBar(
                  model: CustomAppBarModel(
                    title: CustomAppBarTitle(text: AppStrings.libraryTitle),

                    centerTitle: true,

                    bottom: CustomAppBarDivider(),
                  ),
                ),
                body: LibraryPageBody(
                  state: state,
                  reviewStatus: reviewStatus,
                  onRetry: libraryCubit.load,
                  onFilterSelected: libraryCubit.selectFilter,
                  onSearchChanged: libraryCubit.onSearchChanged,
                  onRatingSelected: (selection) => unawaited(
                    reviewActions.saveRating(
                      selection.book.book.workId,
                      selection.rating,
                    ),
                  ),
                  onNoteSelected: (selection) => unawaited(
                    reviewActions.saveNote(
                      selection.book.book.workId,
                      selection.note,
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
