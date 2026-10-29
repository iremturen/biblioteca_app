import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_strings.dart';

class AuthorBioSection extends StatelessWidget {
  const AuthorBioSection({super.key, required this.bio});

  final String? bio;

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
      CustomText(
        model: CustomTextModel(
          text: bio ?? AppStrings.authorNoBiography,
          fontSize: AppFontSize.medium.value,
          height: 1.5,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    ],
  );
}
