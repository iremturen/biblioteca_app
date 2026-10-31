import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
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
    builder: (context, state) => Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 380),
        padding: EdgeInsets.all(AppSpacing.large.value),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.borderGray.withValues(alpha: 0.8),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.charcoal.withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Spacer(),
                  IconButton(
                    tooltip: AppStrings.libraryProgressCancel,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: AppColors.warmGray,
                  ),
                ],
              ),
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.libraryNoteTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.warmGray,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.small.value),
              CustomText(
                model: CustomTextModel(
                  text: bookTitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.charcoal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.large.value),
              CustomTextField(
                model: CustomTextFieldModel(
                  initialValue: state.noteInput,
                  minLines: 4,
                  maxLines: 7,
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
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.borderGray),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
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
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        foregroundColor: AppColors.charcoal,
                        side: const BorderSide(color: AppColors.borderGray),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const CustomText(
                        model: CustomTextModel(
                          text: AppStrings.libraryProgressCancel,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.small.value),
                  Expanded(
                    child: FilledButton(
                      onPressed: () =>
                          Navigator.of(context).pop(state.noteInput.trim()),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        backgroundColor: AppColors.terracotta,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const CustomText(
                        model: CustomTextModel(
                          text: AppStrings.libraryNoteSave,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
