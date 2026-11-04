import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/models/app_bottom_sheet_item.dart';
import '../../../../common/widgets/app_bottom_sheet.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class MoreBooksByAuthorButton extends StatelessWidget {
  const MoreBooksByAuthorButton({
    super.key,
    required this.authors,
    required this.onAuthorSelected,
  });

  final List<AuthorReference> authors;
  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    final linkedAuthors = authors
        .where((author) => author.authorId.isNotEmpty)
        .toList(growable: false);
    if (linkedAuthors.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: AppSpacing.small.value,
      runSpacing: AppSpacing.tiny.value,
      children: [
        for (final author in linkedAuthors.take(2))
          CustomChip(
            label: '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
            backgroundColor: AppColors.mustardGold.withValues(
              alpha: AppOpacity.light.value,
            ),
            textColor: AppColors.mustardGold,
            borderColor: AppColors.mustardGold,
            trailingIcon: Icons.arrow_forward_rounded,
            fontSize: AppFontSize.regular,
            onTap: () => onAuthorSelected(author),
          ),
        if (linkedAuthors.length > 2)
          CustomTextButton(
            model: CustomTextButtonModel(
              text: AppStrings.bookDetailShowAllMoreByAuthors,
              onPressed: () => AppBottomSheet.show<void>(
                context,
                title: AppStrings.bookDetailAllMoreByAuthorsTitle,
                titleStyle: Theme.of(context).textTheme.titleLarge,
                color: AppColors.mustardGold,
                opacity: AppOpacity.light.value,
                items: [
                  for (final author in linkedAuthors)
                    AppBottomSheetItem(
                      label:
                          '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
                      onSelected: () => onAuthorSelected(author),
                      trailingIcon: Icons.arrow_forward_rounded,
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
}
