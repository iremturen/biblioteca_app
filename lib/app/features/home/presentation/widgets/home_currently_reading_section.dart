import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/navigation/book_navigation.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../library/presentation/widgets/library_book_card.dart';

class HomeCurrentlyReadingSection extends StatelessWidget {
  const HomeCurrentlyReadingSection({
    super.key,
    required this.state,
    required this.onSeeAll,
  });

  final LibraryState state;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final readingBooks = state.currentlyReadingBooks
        .take(AppSizes.homeCurrentlyReadingBookLimit)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small.value,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              model: CustomTextModel(
                text: AppStrings.libraryCurrentlyReading,
                fontSize: AppFontSize.large.value,
                fontWeight: FontWeight.bold,
              ),
            ),
            CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.librarySeeAll,
                onPressed: onSeeAll,
              ),
            ),
          ],
        ),
        if (state.status == LibraryLoadStatus.loading && state.books.isEmpty)
          const LinearProgressIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.softSage,
          )
        else if (readingBooks.isEmpty &&
            state.status == LibraryLoadStatus.failure)
          StatusMessage(
            message: state.errorMessage ?? AppStrings.libraryLoadFailed,
            onRetry: context.read<LibraryCubit>().load,
          )
        else if (readingBooks.isEmpty)
          const StatusMessage(
            message: AppStrings.libraryCurrentlyReadingEmpty,
            messageColor: AppColors.warmGray,
          )
        else
          for (final book in readingBooks)
            LibraryBookCard(
              book: book,
              isBusy: state.isMutating,
              onBookSelected: () => context.openBookDetail(book.book),
              onShelfSelected: (shelf) => context
                  .read<LibraryCubit>()
                  .updateShelf(book.book.workId, shelf),
              onProgressSelected: (pages) => context
                  .read<LibraryCubit>()
                  .updateProgress(book.book.workId, pages.$1, pages.$2),
              onRatingSelected: (_) {},
              onNoteSelected: (_) {},
              onRemove: () => context
                  .read<LibraryCubit>()
                  .removeBook(book.book.workId),
              showShelfActions: false,
            ),
      ],
    );
  }
}
