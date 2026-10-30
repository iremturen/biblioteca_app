import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../../common/widgets/expandable_text.dart';

class AuthorBioSection extends StatelessWidget {
  const AuthorBioSection({
    super.key,
    required this.bio,
    required this.isExpanded,
    required this.onExpandedChanged,
    this.birthDate,
    this.deathDate,
  });

  final String? bio;
  final bool isExpanded;
  final ValueChanged<bool> onExpandedChanged;
  final String? birthDate;
  final String? deathDate;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.small.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: AppStrings.authorAbout,
          fontSize: AppFontSize.large.value,
          fontWeight: AppFontWeight.bold.value,
        ),
      ),
      if (birthDate != null || deathDate != null)
        Wrap(
          spacing: AppSpacing.small.value,
          runSpacing: AppSpacing.small.value,
          children: [
            if (birthDate != null)
              CustomChip(
                label: '${AppStrings.authorBorn} $birthDate',
                backgroundColor: AppColors.background,
                textColor: AppColors.warmGray,
                borderColor: AppColors.borderGray,
                fontSize: AppFontSize.tiny,
              ),
            if (deathDate != null)
              CustomChip(
                label: '${AppStrings.authorDied} $deathDate',
                backgroundColor: AppColors.background,
                textColor: AppColors.warmGray,
                borderColor: AppColors.borderGray,
                fontSize: AppFontSize.tiny,
              ),
          ],
        ),
      ExpandableText(
        text: bio ?? AppStrings.authorNoBiography,
        maxLines: AppSizes.expandableTextPreviewMaxLines,
        expanded: isExpanded,
        onExpandedChanged: onExpandedChanged,
      ),
    ],
  );
}
