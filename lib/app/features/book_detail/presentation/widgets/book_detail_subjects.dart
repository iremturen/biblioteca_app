import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import 'book_detail_section.dart';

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
        spacing: AppSizes.bookDetailSubjectChipSpacing,
        runSpacing: AppSizes.bookDetailSubjectChipSpacing,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final subject in subjects.take(
            AppSizes.bookDetailVisibleSubjects,
          ))
            _SubjectChip(label: subject),
          if (subjects.length > AppSizes.bookDetailVisibleSubjects)
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.terracotta,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.small.value,
                ),
                visualDensity: VisualDensity.compact,
              ),
              onPressed: () => _showAllSubjects(context),
              child: CustomText(
                model: CustomTextModel(
                  text: AppStrings.bookDetailShowAllSubjects,
                  style: const TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.terracotta,
                  ),
                  fontSize: AppFontSize.small.value,
                  fontWeight: AppFontWeight.bold.value,
                  color: AppColors.terracotta,
                ),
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
          child: ListView(
            children: [
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.bookDetailSubjects,
                  fontSize: AppFontSize.large.value,
                  fontWeight: AppFontWeight.bold.value,
                ),
              ),
              SizedBox(height: AppSpacing.medium.value),
              Wrap(
                spacing: AppSizes.bookDetailSubjectChipSpacing,
                runSpacing: AppSizes.bookDetailSubjectChipSpacing,
                children: subjects
                    .map((value) => _SubjectChip(label: value))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubjectChip extends StatelessWidget {
  const _SubjectChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Chip(
    visualDensity: VisualDensity.compact,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    padding: EdgeInsets.symmetric(horizontal: AppSpacing.tiny.value),
    labelPadding: EdgeInsets.symmetric(horizontal: AppSpacing.tiny.value),
    backgroundColor: AppColors.terracotta.withValues(alpha: 0.12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
    ),
    side: const BorderSide(color: AppColors.terracotta),
    label: CustomText(
      model: CustomTextModel(
        text: label,
        fontSize: AppFontSize.tiny.value,
        color: AppColors.terracotta,
      ),
    ),
  );
}
