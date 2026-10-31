import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/library_book.dart';
import 'library_book_dialog.dart';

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
      spacing: AppSpacing.tiny.value,
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.all(AppSpacing.small.value),
            decoration: BoxDecoration(
              color: AppColors.searchField.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.small.value,
              children: [
                Row(
                  children: [
                    CustomText(
                      model: CustomTextModel(
                        text: totalPages != null && totalPages > 0
                            ? '${book.effectiveCurrentPage} / $totalPages ${AppStrings.libraryProgressPagesUnit}'
                            : AppStrings.libraryProgressPageCountNotSet,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.warmGray,
                        ),
                      ),
                    ),
                    const Spacer(),
                    CustomText(
                      model: CustomTextModel(
                        text: '$progressPercent%',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
                    minHeight: 12,
                    color: AppColors.primary,
                    backgroundColor: AppColors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ),
        IconButton(
          tooltip: AppStrings.libraryProgressUpdate,
          onPressed: isBusy ? null : () => _editProgress(context),
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints.tightFor(width: 36, height: 36),
          padding: EdgeInsets.zero,
          style: IconButton.styleFrom(
            backgroundColor: AppColors.terracotta,
            foregroundColor: AppColors.white,
            shape: const CircleBorder(),
          ),
          icon: const Icon(Icons.edit_outlined, size: 20),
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
