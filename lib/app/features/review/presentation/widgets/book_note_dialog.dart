import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/book_review.dart';
import '../cubit/review_cubit.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';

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
      child: CustomContainer(
        model: CustomContainerModel(
          constraints: const BoxConstraints(maxWidth: AppSizes.dialogMaxWidth),
          padding: EdgeInsets.all(AppSpacing.large.value),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(
              AppBorderRadius.extraLarge.value,
            ),
            border: Border.all(
              color: AppColors.borderGray.withValues(
                alpha: AppOpacity.strong.value,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.charcoal.withValues(
                  alpha: AppOpacity.subtle.value,
                ),
                blurRadius: AppSpacing.large.value,
                offset: Offset(0, AppSpacing.compact.value),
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
                    CustomIcon(
                      model: CustomIconModel(
                        icon: Icons.close_rounded,
                        tooltip: AppStrings.libraryProgressCancel,
                        color: AppColors.warmGray,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ],
                ),
                CustomText(
                  model: CustomTextModel(
                    text: AppStrings.libraryNoteTitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.warmGray,
                      fontWeight: AppFontWeight.medium.value,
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
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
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
                        borderSide: const BorderSide(
                          color: AppColors.borderGray,
                        ),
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
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGray,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.large.value),
                Row(
                  spacing: AppSpacing.small.value,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size.fromHeight(
                            AppLoadingSize.large.value,
                          ),
                          foregroundColor: AppColors.charcoal,
                          side: const BorderSide(color: AppColors.borderGray),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppBorderRadius.large.value,
                            ),
                          ),
                        ),
                        child: const CustomText(
                          model: CustomTextModel(
                            text: AppStrings.libraryProgressCancel,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: FilledButton(
                        onPressed: () =>
                            Navigator.of(context).pop(state.noteInput.trim()),
                        style: FilledButton.styleFrom(
                          minimumSize: Size.fromHeight(
                            AppLoadingSize.large.value,
                          ),
                          backgroundColor: AppColors.terracotta,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppBorderRadius.large.value,
                            ),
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
    ),
  );
}
