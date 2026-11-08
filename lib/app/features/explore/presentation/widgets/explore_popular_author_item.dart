import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_width.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../author_detail/data/utils/open_library_author_photo_url.dart';
import '../constants/popular_authors.dart';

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
