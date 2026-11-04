import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import 'book_detail_section.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class BookDetailSubjects extends StatelessWidget {
  const BookDetailSubjects({super.key, required this.subjects});

  final List<String> subjects;

  @override
  Widget build(BuildContext context) {
    if (subjects.isEmpty) {
      return BookDetailSection(
        title: AppStrings.bookDetailSubjects,
        child: CustomText(
          model: CustomTextModel(
            text: AppStrings.bookDetailNoSubjects,
            fontSize: AppFontSize.small.value,
            color: AppColors.warmGray,
          ),
        ),
      );
    }

    return BookDetailSection(
      title: AppStrings.bookDetailSubjects,
      child: Wrap(
        spacing: AppSpacing.extraSmall.value,
        runSpacing: AppSpacing.extraSmall.value,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final subject in subjects.take(
            AppSizes.bookDetailVisibleSubjects,
          ))
            CustomChip(
              label: subject,
              backgroundColor: AppColors.terracotta.withValues(
                alpha: AppOpacity.subtle.value,
              ),
              textColor: AppColors.terracotta,
              borderColor: AppColors.terracotta,
              fontSize: AppFontSize.tiny,
            ),
          if (subjects.length > AppSizes.bookDetailVisibleSubjects)
            CustomTextButton(
              model: CustomTextButtonModel(
                text: AppStrings.bookDetailShowAllSubjects,
                onPressed: () => _showAllSubjects(context),
                color: AppColors.terracotta,
                fontSize: AppFontSize.small.value,
                fontWeight: AppFontWeight.bold.value,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.small.value,
                ),
                isCompact: true,
              ),
            ),
        ],
      ),
    );
  }

  void _showAllSubjects(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.large.value),
          child: SingleChildScrollView(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.medium.value,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: AppStrings.bookDetailSubjects,
                      fontSize: AppFontSize.large.value,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                  Wrap(
                    spacing: AppSpacing.extraSmall.value,
                    runSpacing: AppSpacing.extraSmall.value,
                    children: subjects.map((value) {
                      return CustomChip(
                        label: value,
                        backgroundColor: AppColors.terracotta.withValues(
                          alpha: AppOpacity.subtle.value,
                        ),
                        textColor: AppColors.terracotta,
                        borderColor: AppColors.terracotta,
                        fontSize: AppFontSize.tiny,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
