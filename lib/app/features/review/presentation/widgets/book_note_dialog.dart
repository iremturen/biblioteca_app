import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_border_width.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/app_dialog_actions.dart';
import '../../../../common/widgets/app_dialog_shell.dart';
import '../../../../common/widgets/custom_header.dart';
import '../../domain/models/book_review.dart';
import '../cubit/review_cubit.dart';

class BookNoteDialog extends StatelessWidget {
  const BookNoteDialog._({required this.bookTitle});

  final String bookTitle;

  static Future<String?> show(
    BuildContext context, {
    required String bookTitle,
    String? note,
  }) async {
    final cubit = context.read<ReviewCubit>();
    cubit.beginNote(note);
    try {
      return await showDialog<String>(
        context: context,
        builder: (_) => BookNoteDialog._(bookTitle: bookTitle),
      );
    } finally {
      cubit.clearDialog();
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<ReviewCubit, ReviewState>(
    builder: (context, state) => AppDialogShell(
      children: [
        CustomHeader(
          title: AppStrings.libraryNoteTitle,
          subtitle: bookTitle,
          alignment: TextAlign.center,
          titleFontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
          titleFontWeight: AppFontWeight.medium.value,
          titleColor: AppColors.warmGray,
          subtitleFontSize: Theme.of(context).textTheme.headlineSmall?.fontSize,
          subtitleFontWeight: AppFontWeight.bold.value,
          subtitleColor: AppColors.charcoal,
        ),
        SizedBox(height: AppSpacing.large.value),
        CustomTextField(
          model: CustomTextFieldModel(
            initialValue: state.noteInput,
            minLines: AppSizes.noteFieldMinLines,
            maxLines: AppSizes.noteFieldMaxLines,
            maxLength: BookReview.maxNoteLength,
            textCapitalization: TextCapitalization.sentences,
            onChanged: context.read<ReviewCubit>().updateNoteInput,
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
          confirmLabel: AppStrings.libraryNoteSave,
          onCancel: () => Navigator.of(context).pop(),
          onConfirm: () => Navigator.of(context).pop(state.noteInput.trim()),
        ),
      ],
    ),
  );
}
