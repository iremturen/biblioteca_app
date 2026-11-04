import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_opacity.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/library_book.dart';

class LibraryBookProgressDisplay extends StatelessWidget {
  const LibraryBookProgressDisplay({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final totalPages = book.totalPages;
    final progressPercent = book.effectiveProgressPercent;

    return CustomContainer(
      model: CustomContainerModel(
        padding: EdgeInsets.all(AppSpacing.small.value),
        decoration: BoxDecoration(
          color: AppColors.searchField.withValues(
            alpha: AppOpacity.muted.value,
          ),
          borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.small.value,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text: totalPages != null && totalPages > 0
                          ? '${book.effectiveCurrentPage} / $totalPages ${AppStrings.libraryProgressPagesUnit}'
                          : AppStrings.libraryProgressPageCountNotSet,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGray,
                        fontWeight: AppFontWeight.bold.value
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.small.value),
                CustomText(
                  model: CustomTextModel(
                    text: AppStrings.percentValue.replaceAll(
                      '{value}',
                      '$progressPercent',
                    ),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: AppFontWeight.bold.value,
                    ),
                  ),
                ),
              ],
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppBorderRadius.circular.value),
              child: LinearProgressIndicator(
                value: progressPercent / 100,
                minHeight: AppSpacing.compact.value,
                color: AppColors.primary,
                backgroundColor: AppColors.white.withValues(
                  alpha: AppOpacity.high.value,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
