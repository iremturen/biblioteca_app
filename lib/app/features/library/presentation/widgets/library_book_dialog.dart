import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/library_cubit.dart';

enum LibraryBookDialogMode { progress, rating }

class LibraryBookDialog extends StatelessWidget {
  const LibraryBookDialog._({required this.mode});

  final LibraryBookDialogMode mode;

  static Future<(int, int)?> showProgress(
    BuildContext context, {
    required int currentPage,
    int? totalPages,
  }) async {
    final cubit = context.read<LibraryCubit>();
    cubit.beginProgressEdit(currentPage: currentPage, totalPages: totalPages);
    try {
      return await showDialog<(int, int)>(
        context: context,
        builder: (_) =>
            const LibraryBookDialog._(mode: LibraryBookDialogMode.progress),
      );
    } finally {
      cubit.clearDialogInputs();
    }
  }

  static Future<int?> showRating(BuildContext context, {int? rating}) async {
    final cubit = context.read<LibraryCubit>();
    cubit.beginRatingEdit(rating);
    try {
      return await showDialog<int>(
        context: context,
        builder: (_) =>
            const LibraryBookDialog._(mode: LibraryBookDialogMode.rating),
      );
    } finally {
      cubit.clearDialogInputs();
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, state) {
      final cubit = context.read<LibraryCubit>();
      final isProgress = mode == LibraryBookDialogMode.progress;
      return AlertDialog(
        title: Text(
          isProgress
              ? AppStrings.libraryProgressTitle
              : AppStrings.libraryRatingTitle,
        ),
        content: isProgress
            ? _buildProgressFields(context, state, cubit)
            : _buildRatingStars(state, cubit),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(AppStrings.libraryProgressCancel),
          ),
          FilledButton(
            onPressed: isProgress
                ? () => _saveProgress(context, cubit)
                : state.dialogRating == 0
                ? null
                : () => Navigator.of(context).pop(state.dialogRating),
            child: Text(
              isProgress
                  ? AppStrings.libraryProgressSave
                  : AppStrings.libraryRatingSave,
            ),
          ),
        ],
      );
    },
  );

  Widget _buildProgressFields(
    BuildContext context,
    LibraryState state,
    LibraryCubit cubit,
  ) => SingleChildScrollView(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          initialValue: state.progressCurrentPageInput,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: cubit.updateProgressCurrentPageInput,
          decoration: const InputDecoration(
            labelText: AppStrings.libraryProgressCurrentPage,
          ),
        ),
        TextFormField(
          initialValue: state.progressTotalPagesInput,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: cubit.updateProgressTotalPagesInput,
          decoration: const InputDecoration(
            labelText: AppStrings.libraryProgressTotalPages,
          ),
        ),
        if (state.progressInputError != null)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.small.value),
            child: Text(
              state.progressInputError!,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.terracotta),
            ),
          ),
      ],
    ),
  );

  Widget _buildRatingStars(LibraryState state, LibraryCubit cubit) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (var star = 1; star <= 5; star++)
        IconButton(
          tooltip: '$star',
          onPressed: () => cubit.selectDialogRating(star),
          icon: Icon(
            star <= state.dialogRating
                ? Icons.star_rounded
                : Icons.star_outline_rounded,
            color: AppColors.mustardGold,
            size: 32,
          ),
        ),
    ],
  );

  void _saveProgress(BuildContext context, LibraryCubit cubit) {
    final pages = cubit.validateProgressInput();
    if (pages != null) Navigator.of(context).pop(pages);
  }
}
