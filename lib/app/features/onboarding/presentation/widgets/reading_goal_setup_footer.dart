import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';

class ReadingGoalSetupFooter extends StatelessWidget {
  const ReadingGoalSetupFooter({
    super.key,
    required this.isLoading,
    required this.onContinue,
  });

  final bool isLoading;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.medium.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: AppStrings.readingGoalCanChangeLater,
          textAlign: TextAlign.center,
          fontSize: AppFontSize.small.value,
          color: AppColors.warmGray,
        ),
      ),
      CustomButton(
        model: CustomButtonModel(
          text: AppStrings.readingGoalContinue,
          icon: CupertinoIcons.arrow_right,
          height: AppSizes.buttonHeight,
          isExpanded: true,
          isLoading: isLoading,
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          onPressed: isLoading ? null : onContinue,
        ),
      ),
    ],
  );
}
