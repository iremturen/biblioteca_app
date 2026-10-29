import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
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
          TextButton.icon(
            onPressed: () => onAuthorSelected(author),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: EdgeInsets.symmetric(vertical: AppSpacing.tiny.value),
              visualDensity: VisualDensity.compact,
            ),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: CustomText(
              model: CustomTextModel(
                text: '${AppStrings.bookDetailMoreByAuthor} ${author.name}',
                fontSize: AppFontSize.regular.value,
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }
}
