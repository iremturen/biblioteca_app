import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/navigation/book_navigation.dart';
import '../../../../common/widgets/status_message.dart';
import '../cubit/library_cubit.dart';
import '../../domain/models/library_book.dart';
import 'library_book_card.dart';

class LibraryBooksSliver extends StatelessWidget {
  const LibraryBooksSliver({
    super.key,
    required this.state,
    required this.onRatingSelected,
    required this.onNoteSelected,
    required this.isReviewSaving,
  });

  final LibraryState state;
  final ValueChanged<({LibraryBook book, int rating})> onRatingSelected;
  final ValueChanged<({LibraryBook book, String note})> onNoteSelected;
  final bool isReviewSaving;

  @override
  Widget build(BuildContext context) {
    if (state.status == LibraryLoadStatus.loading && state.books.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: CustomLoading(
            model: CustomLoadingModel(
              size: AppLoadingSize.large.value,
              color: AppColors.primary,
            ),
          ),
        ),
      );
    }

    if (state.status == LibraryLoadStatus.empty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: StatusMessage(
          message: AppStrings.libraryEmpty,
          messageColor: AppColors.warmGray,
        ),
      );
    }

    if (state.filteredBooks.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: StatusMessage(
          message: state.searchQuery.trim().isNotEmpty
              ? AppStrings.librarySearchEmpty
              : AppStrings.libraryFilterEmpty,
          messageColor: AppColors.warmGray,
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.large.value,
        0,
        AppSpacing.large.value,
        AppSizes.navBarContentClearance +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      sliver: SliverList.builder(
        itemCount: state.filteredBooks.length,
        itemBuilder: (context, index) {
          final libraryBook = state.filteredBooks[index];
          return Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.medium.value),
            child: LibraryBookCard(
              book: libraryBook,
              isBusy: state.isMutating || isReviewSaving,
              onBookSelected: () => context.openBookDetail(libraryBook.book),
              onShelfSelected: (shelf) => context
                  .read<LibraryCubit>()
                  .updateShelf(libraryBook.book.workId, shelf),
              onProgressSelected: (pages) => context
                  .read<LibraryCubit>()
                  .updateProgress(
                    libraryBook.book.workId,
                    pages.$1,
                    pages.$2,
                  ),
              onRatingSelected: (rating) => onRatingSelected(
                (book: libraryBook, rating: rating),
              ),
              onNoteSelected: (note) => onNoteSelected(
                (book: libraryBook, note: note),
              ),
              onRemove: () => context
                  .read<LibraryCubit>()
                  .removeBook(libraryBook.book.workId),
            ),
          );
        },
      ),
    );
  }
}
