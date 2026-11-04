import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/models/custom_text_button_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_text_button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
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
              onPressed: () => _showAllAuthors(context, linkedAuthors),
              color: AppColors.mustardGold,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
              isCompact: true,
            ),
          ),
      ],
    );
  }

//notum:neden listview
  void _showAllAuthors(
    BuildContext context,
    List<AuthorReference> linkedAuthors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.large.value),
          child: ListView(
            shrinkWrap: true,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.medium.value,
                children: [
                  CustomText(
                    model: CustomTextModel(
                      text: AppStrings.bookDetailAllMoreByAuthorsTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Wrap(
                    spacing: AppSpacing.small.value,
                    runSpacing: AppSpacing.small.value,
                    children: [
                      for (final author in linkedAuthors)
                        CustomChip(
                          label:
                              '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
                          backgroundColor: AppColors.mustardGold.withValues(
                            alpha: AppOpacity.light.value,
                          ),
                          textColor: AppColors.mustardGold,
                          borderColor: AppColors.mustardGold,
                          trailingIcon: Icons.arrow_forward_rounded,
                          onTap: () {
                            Navigator.of(sheetContext).pop();
                            onAuthorSelected(author);
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
