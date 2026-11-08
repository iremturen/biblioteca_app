part of '../library_presentation_imports.dart';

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
    return showDialog<(int, int)>(
      context: context,
      builder: (_) => LibraryBookDialog._(bookTitle: bookTitle),
    ).whenComplete(cubit.clearDialogInputs);
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<LibraryCubit, LibraryState>(
    builder: (context, state) {
      final cubit = context.read<LibraryCubit>();
      return AppDialogShell(
        children: [
          CustomHeader(
            model: CustomHeaderModel(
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
          ),
          SizedBox(height: AppSpacing.large.value),
          LibraryBookProgressDialogFields(state: state, cubit: cubit),
          SizedBox(height: AppSpacing.large.value),
          AppDialogActions(
            cancelLabel: AppStrings.libraryProgressCancel,
            confirmContent: const CustomText(
              model: CustomTextModel(text: AppStrings.libraryProgressSave),
            ),
            onCancel: () => Navigator.of(context).pop(),
            onConfirm: () => _saveProgress(context, cubit),
          ),
        ],
      );
    },
  );

  void _saveProgress(BuildContext context, LibraryCubit cubit) {
    final pages = cubit.validateProgressInput();
    cubit.dispatchDialogResult(
      pages,
      (value) => Navigator.of(context).pop(value),
    );
  }
}
