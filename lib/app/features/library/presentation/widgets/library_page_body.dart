import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';
import '../cubit/library_cubit.dart';
import '../cubit/library_state.dart';
import '../../domain/models/library_book.dart';
import 'library_books_sliver.dart';
import 'library_overview_section.dart';

class LibraryPageBody extends StatelessWidget {
  const LibraryPageBody({
    super.key,
    required this.state,
    required this.reviewStatus,
    required this.onRetry,
    required this.onFilterSelected,
    required this.onSearchChanged,
    required this.onRatingSelected,
    required this.onNoteSelected,
  });

  final LibraryState state;
  final ({bool isSaving, String? errorMessage}) reviewStatus;
  final Future<void> Function() onRetry;
  final ValueChanged<LibraryFilter> onFilterSelected;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<({LibraryBook book, int rating})> onRatingSelected;
  final ValueChanged<({LibraryBook book, String note})> onNoteSelected;

  @override
  Widget build(BuildContext context) {
    if (state.status == LibraryLoadStatus.failure && state.books.isEmpty) {
      return SafeArea(
        child: StatusMessage(
          message: state.errorMessage ?? AppStrings.libraryLoadFailed,
          onRetry: () => onRetry(),
        ),
      );
    }

    final errorMessage = reviewStatus.errorMessage ?? state.errorMessage;
    return SafeArea(
      top: false,
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () => onRetry(),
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
                    LibraryOverviewSection(
                      state: state,
                      onFilterSelected: onFilterSelected,
                      onSearchChanged: onSearchChanged,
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
                        child: CustomTextButton(
                          model: CustomTextButtonModel(
                            text: AppStrings.profileRetry,
                            onPressed: onRetry,
                            icon: Icons.refresh_rounded,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            LibraryBooksSliver(
              state: state,
              onRatingSelected: onRatingSelected,
              onNoteSelected: onNoteSelected,
              isReviewSaving: reviewStatus.isSaving,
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
    );
  }
}
