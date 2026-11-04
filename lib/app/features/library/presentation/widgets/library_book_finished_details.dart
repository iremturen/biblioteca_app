import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/utils/format_date.dart';
import '../../domain/models/library_book.dart';

class LibraryBookFinishedDetails extends StatelessWidget {
  const LibraryBookFinishedDetails({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.tiny.value,
      children: [
        if (book.finishedAt != null)
          CustomText(
            model: CustomTextModel(
              text:
                  '${AppStrings.libraryFinishedOn} ${formatDate(book.finishedAt!)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              fontSize: AppFontSize.tiny.value,
              color: AppColors.terracotta,
            ),
          ),
        if (book.rating != null)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.tiny.value,
            children: [
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.ratingStar * book.rating!,
                  color: AppColors.mustardGold,
                ),
              ),
              CustomText(
                model: CustomTextModel(
                  text: AppStrings.ratingOutOfFive.replaceAll(
                    '{rating}',
                    '${book.rating}',
                  ),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.warmGray,
                    fontWeight: AppFontWeight.medium.value,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
