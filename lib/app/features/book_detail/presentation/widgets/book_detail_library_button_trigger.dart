import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';

class BookDetailLibraryButtonTrigger extends StatelessWidget {
  const BookDetailLibraryButtonTrigger({
    super.key,
    required this.controller,
    required this.isMutating,
    required this.isSaved,
    required this.label,
  });

  final MenuController controller;
  final bool isMutating;
  final bool isSaved;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
        onTap: isMutating
            ? null
            : () => controller.isOpen ? controller.close() : controller.open(),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.medium.value,
              vertical: AppSpacing.small.value,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSpacing.small.value,
              children: [
                CustomIcon(
                  model: CustomIconModel(
                    icon: isSaved
                        ? Icons.bookmark_added_outlined
                        : Icons.bookmark_add_outlined,
                    color: AppColors.white,
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: label,
                    color: AppColors.white,
                  ),
                ),
                const CustomIcon(
                  model: CustomIconModel(
                    icon: Icons.keyboard_arrow_down_rounded,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
