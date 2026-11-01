import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/library_book.dart';
import 'library_book_dialog.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';

class LibraryBookProgressSection extends StatelessWidget {
  const LibraryBookProgressSection({
    super.key,
    required this.book,
    required this.isBusy,
    required this.onProgressSelected,
  });

  final LibraryBook book;
  final bool isBusy;
  final Future<bool> Function((int, int) pages) onProgressSelected;

  @override
  Widget build(BuildContext context) {
    final totalPages = book.totalPages;
    final progressPercent = book.effectiveProgressPercent;

    return Row(
      spacing: AppSpacing.small.value,
      children: [
        Expanded(
          child: CustomContainer(
            model: CustomContainerModel(
              padding: EdgeInsets.all(AppSpacing.small.value),
              decoration: BoxDecoration(
                color: AppColors.searchField.withValues(
                  alpha: AppOpacity.muted.value,
                ),
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.medium.value,
                ),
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
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.warmGray),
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
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.primary,
                                fontWeight: AppFontWeight.bold.value,
                              ),
                        ),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppBorderRadius.circular.value,
                    ),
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
          ),
        ),
        IconButton(
          tooltip: AppStrings.libraryProgressUpdate,
          onPressed: isBusy ? null : () => _editProgress(context),
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints.tightFor(
            width: AppSizes.libraryProgressButtonSize,
            height: AppSizes.libraryProgressButtonSize,
          ),
          padding: EdgeInsets.zero,
          style: IconButton.styleFrom(
            backgroundColor: AppColors.terracotta,
            foregroundColor: AppColors.white,
            shape: const CircleBorder(),
          ),
          icon: Icon(
            Icons.edit_outlined,
            size: AppLoadingSize.small.value,
          ),
        ),
      ],
    );
  }

  Future<void> _editProgress(BuildContext context) async {
    final pages = await LibraryBookDialog.showProgress(
      context,
      currentPage: book.effectiveCurrentPage,
      totalPages: book.totalPages,
      bookTitle: book.book.title,
    );
    if (pages != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(onProgressSelected(pages).catchError((Object _) => false));
      });
    }
  }
}
