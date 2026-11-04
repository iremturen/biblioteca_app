import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_border_width.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_field_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/library_cubit.dart';

class LibraryBookProgressDialogFields extends StatelessWidget {
  const LibraryBookProgressDialogFields({
    super.key,
    required this.state,
    required this.cubit,
  });

  final LibraryState state;
  final LibraryCubit cubit;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.compact.value,
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CustomTextField(
        model: CustomTextFieldModel(
          initialValue: state.progressCurrentPageInput,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: cubit.updateProgressCurrentPageInput,
          decoration: _inputDecoration(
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
          decoration: _inputDecoration(
            labelText: AppStrings.libraryProgressTotalPages,
          ),
        ),
      ),
      if (state.progressInputError case final error?)
        CustomText(
          model: CustomTextModel(
            text: error,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.terracotta),
          ),
        ),
    ],
  );

  InputDecoration _inputDecoration({required String labelText}) =>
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
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          borderSide: const BorderSide(color: AppColors.borderGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          borderSide: BorderSide(
            color: AppColors.primary,
            width: AppBorderWidth.normal.value,
          ),
        ),
      );
}
