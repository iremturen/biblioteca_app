import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/custom_app_bar_model.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_scaffold.dart';
import '../../../review/presentation/cubit/review_cubit.dart';
import '../library_review_actions.dart';
import '../cubit/library_cubit.dart';
import '../widgets/library_page_body.dart';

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
                    title: AppStrings.libraryTitle,
                    centerTitle: true,
                    showDivider: true,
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
