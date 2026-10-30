import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_chip.dart';
import '../../../author_detail/domain/models/author_reference.dart';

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
    final linkedAuthors = authors.where((author) => author.authorId.isNotEmpty);
    if (linkedAuthors.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: AppSpacing.small.value,
      runSpacing: AppSpacing.tiny.value,
      children: [
        for (final author in linkedAuthors)
          CustomChip(
            label: '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
            backgroundColor: AppColors.mustardGold.withValues(alpha: 0.16),
            textColor: AppColors.mustardGold,
            borderColor: AppColors.mustardGold,
            trailingIcon: Icons.arrow_forward_rounded,
            fontSize: AppFontSize.regular,
            onTap: () => onAuthorSelected(author),
          ),
      ],
    );
  }
}
