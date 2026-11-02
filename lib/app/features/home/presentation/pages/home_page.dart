import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/widgets/status_message.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../library/presentation/widgets/library_book_card.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../library/domain/models/library_book.dart';
import '../widgets/annual_reading_goal_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSeeAllReading});

  final VoidCallback onSeeAllReading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScaffold(
      constrainBody: true,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          backgroundColor: theme.colorScheme.primary,
          centerTitle: true,
          titleWidget: CustomText(
            model: CustomTextModel(
              text: AppStrings.appTitle,
              fontSize: AppFontSize.extraLarge.value,
              color: theme.colorScheme.surface,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<LibraryCubit, LibraryState>(
          builder: (context, state) {
            final readingBooks = state.currentlyReadingBooks.take(2).toList();
            return BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, profileState) {
                final currentYear = DateTime.now().year;
                final booksCompleted = state.books
                    .where(
                      (book) =>
                          book.shelf == LibraryShelfStatus.finished &&
                          book.finishedAt?.year == currentYear,
                    )
                    .length;

                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.large.value,
                    AppSpacing.large.value,
                    AppSpacing.large.value,
                    AppSizes.navBarContentClearance +
                        MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.large.value,
                      children: [
                        AnnualReadingGoalCard(
                          goal: profileState.annualReadingGoal,
                          booksCompleted: booksCompleted,
                          year: currentYear,
                        ),
                        Column(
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
                                TextButton(
                                  onPressed: onSeeAllReading,
                                  child: const CustomText(
                                    model: CustomTextModel(
                                      text: AppStrings.librarySeeAll,
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (state.status == LibraryLoadStatus.loading &&
                                state.books.isEmpty)
                              const LinearProgressIndicator(
                                color: AppColors.primary,
                                backgroundColor: AppColors.softSage,
                              )
                            else if (readingBooks.isEmpty &&
                                state.status == LibraryLoadStatus.failure)
                              StatusMessage(
                                message:
                                    state.errorMessage ??
                                    AppStrings.libraryLoadFailed,
                                onRetry: context.read<LibraryCubit>().load,
                              )
                            else if (readingBooks.isEmpty)
                              const StatusMessage(
                                message:
                                    AppStrings.libraryCurrentlyReadingEmpty,
                                messageColor: AppColors.warmGray,
                              )
                            else
                              for (final book in readingBooks)
                                LibraryBookCard(
                                  book: book,
                                  isBusy: state.isMutating,
                                  onBookSelected: () => context.pushNamed<void>(
                                    AppRoutes.bookDetailName,
                                    pathParameters: {
                                      'workId': book.book.workId,
                                    },
                                    extra: book.book,
                                  ),
                                  onShelfSelected: (shelf) => context
                                      .read<LibraryCubit>()
                                      .updateShelf(book.book.workId, shelf),
                                  onProgressSelected: (pages) => context
                                      .read<LibraryCubit>()
                                      .updateProgress(
                                        book.book.workId,
                                        pages.$1,
                                        pages.$2,
                                      ),
                                  onRatingSelected: (_) {},
                                  onNoteSelected: (_) {},
                                  onRemove: () => context
                                      .read<LibraryCubit>()
                                      .removeBook(book.book.workId),
                                  showShelfActions: false,
                                ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
