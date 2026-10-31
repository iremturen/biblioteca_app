import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';

class LibraryStatsCard extends StatelessWidget {
  const LibraryStatsCard({
    super.key,
    required this.label,
    required this.value,
    required this.accentColor,
  });

  final String label;
  final int value;
  final Color accentColor;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(AppSizes.libraryStatsCardPadding),
      decoration: BoxDecoration(
        color: accentColor,
        borderRadius: BorderRadius.circular(AppSizes.libraryStatsCardRadius),
        border: Border.all(
          color: AppColors.white.withValues(
            alpha: AppSizes.libraryStatsCardBorderOpacity,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            model: CustomTextModel(
              text: '$value',
              fontSize: AppFontSize.large.value,
              fontWeight: AppFontWeight.bold.value,
              color: AppColors.white,
            ),
          ),
          CustomText(
            model: CustomTextModel(
              text: label,
              fontSize: AppFontSize.tiny.value,
              color: AppColors.white,
              maxLines: AppSizes.libraryBookTitleMaxLines,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ),
  );
}
