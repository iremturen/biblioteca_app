import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../author_detail/data/utils/open_library_author_photo_url.dart';
import '../../../author_detail/domain/models/author_reference.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../constants/popular_authors.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';

class ExplorePopularAuthors extends StatelessWidget {
  const ExplorePopularAuthors({super.key, required this.onAuthorSelected});

  final ValueChanged<AuthorReference> onAuthorSelected;

//notum:nedne listview ve separeted ne
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.explorePopularAuthorSectionHeight,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.large.value),
        scrollDirection: Axis.horizontal,
        itemCount: popularAuthors.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSpacing.medium.value),
        itemBuilder: (context, index) {
          final author = popularAuthors[index];
          return _PopularAuthorStory(
            author: author,
            onTap: () => onAuthorSelected(
              AuthorReference(authorId: author.id, name: author.name),
            ),
          );
        },
      ),
    );
  }
}

class _PopularAuthorStory extends StatelessWidget {
  const _PopularAuthorStory({required this.author, required this.onTap});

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
            Container(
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
                child: photoUrl == null
                    ? const _AuthorPlaceholder()
                    : CachedNetworkImage(
                        imageUrl: photoUrl,
                        width: AppSizes.explorePopularAuthorAvatarSize,
                        height: AppSizes.explorePopularAuthorAvatarSize,
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => const _AuthorPlaceholder(),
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
