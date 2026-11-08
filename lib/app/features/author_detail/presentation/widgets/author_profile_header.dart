part of '../author_detail_presentation_imports.dart';

class AuthorProfileHeader extends StatelessWidget {
  final String displayName;
  final String? photoUrl;
  final AuthorPhotoView photoView;

  const AuthorProfileHeader({
    super.key,
    required this.displayName,
    required this.photoUrl,
    required this.photoView,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      spacing: AppSpacing.medium.value,
      children: [
        CustomContainer(
          model: CustomContainerModel(
            width: AppSizes.authorPhotoSize,
            height: AppSizes.authorPhotoSize,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.softSage,
            ),
            child: <AuthorPhotoView, Widget Function()>{
              AuthorPhotoView.placeholder: () => CustomIcon(
                model: CustomIconModel(
                  icon: Icons.person_rounded,
                  size: AppLoadingSize.large.value,
                  color: AppColors.primary,
                ),
              ),
              AuthorPhotoView.image: () => CachedNetworkImage(
                imageUrl: photoUrl!,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => CustomIcon(
                  model: CustomIconModel(
                    icon: Icons.person_rounded,
                    size: AppLoadingSize.large.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
            }[photoView]!(),
          ),
        ),
        CustomText(
          model: CustomTextModel(
            text: displayName,
            fontSize: AppFontSize.extraLarge.value,
            fontWeight: AppFontWeight.bold.value,
            textAlign: TextAlign.center,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
