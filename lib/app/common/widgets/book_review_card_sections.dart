import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../models/book_review_card_data.dart';

class BookReviewCardHeader extends StatelessWidget {
  const BookReviewCardHeader({super.key, required this.data, this.onTap});

  final BookReviewCardData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.small.value,
    children: [
      CircleAvatar(
        radius: AppFontSize.large.value,
        backgroundColor: AppColors.softSage,
        foregroundImage: data.avatarImage,
        child: const Icon(Icons.person, color: AppColors.primary),
      ),
      Expanded(
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                model: CustomTextModel(
                  text: data.primaryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  fontSize: AppFontSize.regular.value,
                  fontWeight: AppFontWeight.bold.value,
                ),
              ),
              CustomText(
                model: CustomTextModel(
                  text: data.secondaryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  fontSize: AppFontSize.small.value,
                  color: AppColors.warmGray,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
