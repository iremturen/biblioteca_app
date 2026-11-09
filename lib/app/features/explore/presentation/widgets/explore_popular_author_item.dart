part of '../explore_presentation_imports.dart';

class ExplorePopularAuthorItem extends StatelessWidget {
  const ExplorePopularAuthorItem({
    super.key,
    required this.author,
    required this.onTap,
  });

  final PopularAuthor author;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final photoUrl = OpenLibraryAuthorPhotoUrl.fromAuthorId(author.id);

    return SizedBox(
      width: AppSizes.explorePopularAuthorItemWidth,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          AppSizes.explorePopularAuthorItemWidth,
        ),
        child: Column(
          spacing: AppSpacing.small.value,
          children: [
            CustomContainer(
              model: CustomContainerModel(
                width: AppSizes.explorePopularAuthorAvatarSize,
                height: AppSizes.explorePopularAuthorAvatarSize,
                foregroundDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary,
                    width: AppBorderWidth.thick.value,
                  ),
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: photoUrl ?? '',
                    width: AppSizes.explorePopularAuthorAvatarSize,
                    height: AppSizes.explorePopularAuthorAvatarSize,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => const _AuthorPlaceholder(),
                    errorWidget: (_, _, _) => const _AuthorPlaceholder(),
                  ),
                ),
              ),
            ),
            CustomText(
              model: CustomTextModel(
                text: author.name,
                fontSize: AppFontSize.small.value,
                textAlign: TextAlign.center,
                maxLines: AppSizes.exploreAuthorNameMaxLines,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthorPlaceholder extends StatelessWidget {
  const _AuthorPlaceholder();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.softSage,
      child: Center(
        child: CustomIcon(
          model: CustomIconModel(
            icon: Icons.person_rounded,
            size: AppLoadingSize.medium.value,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
