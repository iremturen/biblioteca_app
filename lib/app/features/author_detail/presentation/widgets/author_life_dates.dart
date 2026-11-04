import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';

class AuthorLifeDates extends StatelessWidget {
  final String? birthDate;
  final String? deathDate;

  const AuthorLifeDates({super.key, this.birthDate, this.deathDate});

  @override
  Widget build(BuildContext context) {
    return Wrap(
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
    );
  }
}
