part of 'common_widgets_imports.dart';

class BookNoteDialogCubit extends Cubit<String> {
  BookNoteDialogCubit(super.initialNote);

  void updateNote(String note) => emit(note);
}

class BookNoteDialog extends StatelessWidget {
  const BookNoteDialog({
    super.key,
    required this.bookTitle,
    required this.maxLength,
    this.note,
  });

  final String bookTitle;
  final String? note;
  final int maxLength;

  static Future<String?> show(
    BuildContext context, {
    required String bookTitle,
    String? note,
    required int maxLength,
  }) => showDialog<String>(
    context: context,
    builder: (_) => BlocProvider(
      create: (_) => BookNoteDialogCubit(note ?? ''),
      child: BookNoteDialog(
        bookTitle: bookTitle,
        note: note,
        maxLength: maxLength,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return AppDialogShell(
      children: [
        CustomHeader(
          model: CustomHeaderModel(
            title: AppStrings.libraryNoteTitle,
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
          ),
        ),
        SizedBox(height: AppSpacing.large.value),
        CustomTextField(
          model: CustomTextFieldModel(
            initialValue: note ?? '',
            minLines: AppSizes.noteFieldMinLines,
            maxLines: AppSizes.noteFieldMaxLines,
            maxLength: maxLength,
            textCapitalization: TextCapitalization.sentences,
            onChanged: context.read<BookNoteDialogCubit>().updateNote,
            decoration: InputDecoration(
              hintText: AppStrings.libraryNoteHint,
              filled: true,
              fillColor: AppColors.background,
              alignLabelWithHint: true,
              contentPadding: EdgeInsets.all(AppSpacing.medium.value),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.large.value,
                ),
                borderSide: const BorderSide(color: AppColors.borderGray),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.large.value,
                ),
                borderSide: BorderSide(
                  color: AppColors.primary,
                  width: AppBorderWidth.normal.value,
                ),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.libraryNotePrivacy,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.warmGray),
            ),
          ),
        ),
        SizedBox(height: AppSpacing.large.value),
        AppDialogActions(
          cancelLabel: AppStrings.libraryProgressCancel,
          confirmContent: const CustomText(
            model: CustomTextModel(text: AppStrings.libraryNoteSave),
          ),
          onCancel: () => Navigator.of(context).pop(),
          onConfirm: () => Navigator.of(
            context,
          ).pop(context.read<BookNoteDialogCubit>().state.trim()),
        ),
      ],
    );
  }
}
