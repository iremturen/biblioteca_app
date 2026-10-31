import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/library_cubit.dart';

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
      return Dialog(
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
                  text: AppStrings.libraryProgressTitle,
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
              _buildProgressFields(context, state, cubit),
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
                      onPressed: () => _saveProgress(context, cubit),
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
                          text: AppStrings.libraryProgressSave,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );

  Widget _buildProgressFields(
    BuildContext context,
    LibraryState state,
    LibraryCubit cubit,
  ) => SingleChildScrollView(
    child: Column(
      spacing: AppSizes.spacingSmall,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          model: CustomTextFieldModel(
            initialValue: state.progressCurrentPageInput,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: cubit.updateProgressCurrentPageInput,
            decoration: _progressInputDecoration(
              labelText: AppStrings.libraryProgressCurrentPage,
            ),
          ),
        ),
        CustomTextField(
          model: CustomTextFieldModel(
            initialValue: state.progressTotalPagesInput,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: cubit.updateProgressTotalPagesInput,
            decoration: _progressInputDecoration(
              labelText: AppStrings.libraryProgressTotalPages,
            ),
          ),
        ),
        if (state.progressInputError != null)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.small.value),
            child: CustomText(
              model: CustomTextModel(
                text: state.progressInputError!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.terracotta),
              ),
            ),
          ),
      ],
    ),
  );

  InputDecoration _progressInputDecoration({required String labelText}) =>
      InputDecoration(
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        filled: true,
        fillColor: AppColors.background,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.medium.value,
          vertical: AppSpacing.medium.value,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.borderGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      );

  void _saveProgress(BuildContext context, LibraryCubit cubit) {
    final pages = cubit.validateProgressInput();
    if (pages != null) Navigator.of(context).pop(pages);
  }
}
