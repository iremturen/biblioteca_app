part of '../common_widgets_imports.dart';

class BookRatingDialogCubit extends Cubit<int> {
  BookRatingDialogCubit(super.initialRating);

  void selectRating(int rating) => emit(rating);
}

class BookRatingDialog extends StatelessWidget {
  const BookRatingDialog({
    super.key,
    required this.bookTitle,
    required this.confirmAction,
  });

  final String bookTitle;
  final VoidCallback? Function(int rating, VoidCallback action) confirmAction;

  static VoidCallback? _alwaysConfirm(int rating, VoidCallback action) =>
      action;

  static Future<int?> show(
    BuildContext context, {
    required String bookTitle,
    VoidCallback? Function(int rating, VoidCallback action) confirmAction =
        _alwaysConfirm,
    int? rating,
  }) => showDialog<int>(
    context: context,
    builder: (_) => BlocProvider(
      create: (_) => BookRatingDialogCubit(rating ?? 0),
      child: BookRatingDialog(
        bookTitle: bookTitle,
        confirmAction: confirmAction,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => BlocBuilder<BookRatingDialogCubit, int>(
    builder: (context, selectedRating) => AppDialogShell(
      children: [
        CustomHeader(
          model: CustomHeaderModel(
            title: AppStrings.libraryRatingTitle,
            subtitle: bookTitle,
            alignment: TextAlign.center,
            titleFontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
            titleFontWeight: AppFontWeight.medium.value,
            titleColor: AppColors.warmGray,
            subtitleFontSize: Theme.of(
              context,
            ).textTheme.headlineSmall?.fontSize,
            subtitleFontWeight: AppFontWeight.bold.value,
            subtitleColor: AppColors.charcoal,
            spacing: AppSpacing.small.value,
          ),
        ),
        SizedBox(height: AppSpacing.medium.value),
        BookRatingDialogStars(
          rating: selectedRating,
          onSelected: context.read<BookRatingDialogCubit>().selectRating,
        ),
        SizedBox(height: AppSpacing.small.value),
        BookRatingDialogPrompt(rating: selectedRating),
        SizedBox(height: AppSpacing.large.value),
        BookRatingDialogActions(
          onCancel: () => Navigator.of(context).pop(),
          onConfirm: confirmAction(
            selectedRating,
            () => Navigator.of(context).pop(selectedRating),
          ),
        ),
      ],
    ),
  );
}
