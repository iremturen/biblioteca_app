part of '../explore_presentation_imports.dart';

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
