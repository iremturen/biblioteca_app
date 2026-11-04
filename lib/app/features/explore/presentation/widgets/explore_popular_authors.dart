import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../constants/popular_authors.dart';
import 'explore_popular_author_item.dart';

class ExplorePopularAuthors extends StatelessWidget {
  const ExplorePopularAuthors({super.key, required this.onAuthorSelected});

  final ValueChanged<AuthorReference> onAuthorSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.large.value,
            AppSpacing.small.value,
            AppSpacing.large.value,
            AppSpacing.small.value,
          ),
          child: CustomText(
            model: CustomTextModel(
              text: AppStrings.explorePopularAuthorsTitle,
              fontSize: AppFontSize.large.value,
              fontWeight: AppFontWeight.bold.value,
            ),
          ),
        ),
        SizedBox(
          height: AppSizes.explorePopularAuthorSectionHeight,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
            scrollDirection: Axis.horizontal,
            itemCount: popularAuthors.length,
            separatorBuilder: (_, _) =>
                SizedBox(width: AppSpacing.medium.value),
            itemBuilder: (context, index) {
              final author = popularAuthors[index];
              return ExplorePopularAuthorItem(
                author: author,
                onTap: () => onAuthorSelected(
                  AuthorReference(authorId: author.id, name: author.name),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
