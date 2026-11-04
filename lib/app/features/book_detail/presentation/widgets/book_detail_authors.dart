import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_opacity.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/models/app_bottom_sheet_item.dart';
import '../../../../common/widgets/app_bottom_sheet.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../author_detail/domain/models/author_reference.dart';

class BookDetailAuthors extends StatelessWidget {
  const BookDetailAuthors({
    super.key,
    required this.authors,
    required this.onAuthorSelected,
  });

  final List<AuthorReference> authors;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    if (authors.isEmpty) {
      return CustomText(
        model: CustomTextModel(
          text: AppStrings.exploreUnknownAuthor,
          fontSize: AppFontSize.medium.value,
          color: AppColors.warmGray,
        ),
      );
    }

    return Wrap(
      spacing: AppSpacing.small.value,
      runSpacing: AppSpacing.small.value,
      children: [
        _authorLabel(authors.first, onSelected: onAuthorSelected),
        if (authors.length > 1)
          CustomTextButton(
            model: CustomTextButtonModel(
              text: AppStrings.bookDetailShowAllAuthors,
              onPressed: () => AppBottomSheet.show<void>(
                context,
                title: AppStrings.bookDetailAuthors,
                color: AppColors.mustardGold,
                opacity: AppOpacity.light.value,
                items: [
                  for (final author in authors)
                    AppBottomSheetItem(
                      label: author.name,
                      isChip: author.authorId.isNotEmpty,
                      textColor: AppColors.warmGray,
                      onSelected: author.authorId.isEmpty
                          ? null
                          : () => onAuthorSelected(author),
                    ),
                ],
              ),
              color: AppColors.mustardGold,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
              isCompact: true,
            ),
          ),
      ],
    );
  }

  Widget _authorLabel(
    AuthorReference author, {
    required ValueChanged<AuthorReference> onSelected,
  }) {
    if (author.authorId.isEmpty) {
      return CustomText(
        model: CustomTextModel(
          text: author.name,
          fontSize: AppFontSize.medium.value,
          color: AppColors.warmGray,
        ),
      );
    }

    return CustomChip(
      label: author.name,
      backgroundColor: AppColors.mustardGold.withValues(
        alpha: AppOpacity.light.value,
      ),
      textColor: AppColors.mustardGold,
      borderColor: AppColors.mustardGold,
      onTap: () => onSelected(author),
    );
  }
}
