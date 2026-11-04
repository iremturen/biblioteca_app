import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/app_dialog_actions.dart';
import '../../../../common/widgets/app_dialog_shell.dart';
import '../../../../common/widgets/custom_header.dart';
import '../cubit/library_cubit.dart';
import 'library_book_progress_dialog_fields.dart';

class LibraryBookDialog extends StatelessWidget {
  const LibraryBookDialog._({required this.bookTitle});

  final String bookTitle;

  static Future<(int, int)?> showProgress(
    BuildContext context, {
    required int currentPage,
    int? totalPages,
    required String bookTitle,
  }) async {
    final cubit = context.read<LibraryCubit>();
    cubit.beginProgressEdit(currentPage: currentPage, totalPages: totalPages);
    try {
      return await showDialog<(int, int)>(
        context: context,
        builder: (_) => LibraryBookDialog._(bookTitle: bookTitle),
      );
    } finally {
      cubit.clearDialogInputs();
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, state) {
      final cubit = context.read<LibraryCubit>();
      return AppDialogShell(
        children: [
          CustomHeader(
            title: AppStrings.libraryProgressTitle,
            subtitle: bookTitle,
            alignment: TextAlign.center,
            titleFontSize:
                Theme.of(context).textTheme.bodyMedium?.fontSize ??
                AppFontSize.medium.value,
            titleFontWeight: AppFontWeight.medium.value,
            titleColor: AppColors.warmGray,
            subtitleFontSize:
                Theme.of(context).textTheme.headlineSmall?.fontSize ??
                AppFontSize.extraLarge.value,
            subtitleFontWeight: AppFontWeight.bold.value,
            subtitleColor: AppColors.charcoal,
            spacing: AppSpacing.small.value,
          ),
          SizedBox(height: AppSpacing.large.value),
          LibraryBookProgressDialogFields(state: state, cubit: cubit),
          SizedBox(height: AppSpacing.large.value),
          AppDialogActions(
            cancelLabel: AppStrings.libraryProgressCancel,
            confirmLabel: AppStrings.libraryProgressSave,
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () => _saveProgress(context, cubit),
          ),
        ],
      );
    },
  );

  void _saveProgress(BuildContext context, LibraryCubit cubit) {
    final pages = cubit.validateProgressInput();
    if (pages != null) Navigator.of(context).pop(pages);
  }
}
