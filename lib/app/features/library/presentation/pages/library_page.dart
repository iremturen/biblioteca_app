import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_routes.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_search_bar.dart';
import '../../../../common/widgets/status_message.dart';
import '../cubit/library_cubit.dart';
import '../widgets/library_book_card.dart';
import '../widgets/library_filter_bar.dart';
import '../widgets/library_stats_overview.dart';
import '../../../review/presentation/cubit/review_cubit.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, state) => BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, reviewState) {
        final cubit = context.read<LibraryCubit>();
        final errorMessage = reviewState.errorMessage ?? state.errorMessage;
        if (state.status == LibraryLoadStatus.failure && state.books.isEmpty) {
          return CustomScaffold(
            constrainBody: true,
            backgroundColor: AppColors.background,
            appBar: const CustomAppBar(
              model: CustomAppBarModel(
                title: AppStrings.libraryTitle,
                centerTitle: true,
                showDivider: true,
              ),
            ),
            body: SafeArea(
              child: StatusMessage(
                message: state.errorMessage ?? AppStrings.libraryLoadFailed,
                onRetry: cubit.load,
              ),
            ),
          );
        }

        return CustomScaffold(
          constrainBody: true,
          backgroundColor: AppColors.background,
          appBar: const CustomAppBar(
            model: CustomAppBarModel(
              title: AppStrings.libraryTitle,
              centerTitle: true,
              showDivider: true,
            ),
          ),
          body: SafeArea(
            top: false,
            bottom: false,
            child: RefreshIndicator(
              onRefresh: cubit.load,
              color: AppColors.primary,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.medium.value,
                      AppSpacing.large.value,
                      AppSpacing.large.value,
                      AppSpacing.medium.value,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        spacing: AppSpacing.large.value,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LibraryStatsOverview(
                            totalBooks: state.books.length,
                            readingBooks: state.readingCount,
                            finishedBooks: state.finishedCount,
                          ),
                          LibraryFilterBar(
                            selectedFilter: state.filter,
                            onFilterSelected: cubit.selectFilter,
                          ),
                          CustomSearchBar(
                            hintText: AppStrings.librarySearchHint,
                            verticalPadding: AppSpacing.compact.value,
                            onChanged: cubit.onSearchChanged,
                          ),
                          if ((state.status == LibraryLoadStatus.loading ||
                                  state.isMutating) &&
                              state.books.isNotEmpty)
                            const LinearProgressIndicator(
                              color: AppColors.primary,
                              backgroundColor: AppColors.softSage,
                            ),
                          if (errorMessage != null && state.books.isNotEmpty)
                            CustomText(
                              model: CustomTextModel(
                                text: errorMessage,
                                fontSize: AppFontSize.small.value,
                                color: AppColors.terracotta,
                              ),
                            ),
                          if (state.status == LibraryLoadStatus.failure &&
                              state.books.isNotEmpty)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                onPressed: cubit.load,
                                icon: const CustomIcon(
                                  model: CustomIconModel(
                                    icon: Icons.refresh_rounded,
                                  ),
                                ),
                                label: const CustomText(
                                  model: CustomTextModel(
                                    text: AppStrings.profileRetry,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (state.status == LibraryLoadStatus.loading &&
                      state.books.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CustomLoading(
                          model: CustomLoadingModel(
                            size: AppLoadingSize.large.value,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    )
                  else if (state.status == LibraryLoadStatus.empty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message: AppStrings.libraryEmpty,
                        messageColor: AppColors.warmGray,
                      ),
                    )
                  else if (state.filteredBooks.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: StatusMessage(
                        message: state.searchQuery.trim().isNotEmpty
                            ? AppStrings.librarySearchEmpty
                            : AppStrings.libraryFilterEmpty,
                        messageColor: AppColors.warmGray,
                      ),
                    )
                  else
                    SliverPadding(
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
                            padding: EdgeInsets.only(
                              bottom: AppSpacing.medium.value,
                            ),
                            child: LibraryBookCard(
                              book: libraryBook,
                              isBusy: state.isMutating || reviewState.isSaving,
                              onBookSelected: () =>
                                  _openBookDetail(context, libraryBook.book),
                              onShelfSelected: (shelf) => cubit.updateShelf(
                                libraryBook.book.workId,
                                shelf,
                              ),
                              onProgressSelected: (pages) =>
                                  cubit.updateProgress(
                                    libraryBook.book.workId,
                                    pages.$1,
                                    pages.$2,
                                  ),
                              onRatingSelected: (rating) => unawaited(
                                _saveRating(
                                  context,
                                  libraryBook.book.workId,
                                  rating,
                                ),
                              ),
                              onNoteSelected: (note) => unawaited(
                                _saveNote(
                                  context,
                                  libraryBook.book.workId,
                                  note,
                                ),
                              ),
                              onRemove: () =>
                                  cubit.removeBook(libraryBook.book.workId),
                            ),
                          );
                        },
                      ),
                    ),
                  if (state.filteredBooks.isEmpty)
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height:
                            AppSizes.navBarContentClearance +
                            MediaQuery.viewPaddingOf(context).bottom,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );

  Future<void> _saveRating(
    BuildContext context,
    String workId,
    int rating,
  ) async {
    final saved = await context.read<ReviewCubit>().saveRating(workId, rating);
    if (saved && context.mounted) {
      context.read<LibraryCubit>().updateBookRating(workId, rating);
    }
  }

  Future<void> _saveNote(
    BuildContext context,
    String workId,
    String note,
  ) async {
    final saved = await context.read<ReviewCubit>().saveNote(workId, note);
    if (saved && context.mounted) {
      context.read<LibraryCubit>().updateBookNote(
        workId,
        note.trim().isEmpty ? null : note.trim(),
      );
    }
  }

  void _openBookDetail(BuildContext context, BookSummary book) {
    context.pushNamed<void>(
      AppRoutes.bookDetailName,
      pathParameters: {'workId': book.workId},
      extra: book,
    );
  }
}
