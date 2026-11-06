part of '../author_detail_presentation_imports.dart';

class AuthorProfileHeader extends StatelessWidget {
  final String displayName;
  final String photoUrl;

  const AuthorProfileHeader({
    super.key,
    required this.displayName,
    required this.photoUrl,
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
            child: CachedNetworkImage(
              imageUrl: photoUrl,
              fit: BoxFit.cover,
              placeholder: (_, _) => _fallbackAvatar(),
              errorWidget: (_, _, _) => _fallbackAvatar(),
            ),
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

  Widget _fallbackAvatar() => CustomIcon(
    model: CustomIconModel(
      icon: Icons.person_rounded,
      size: AppLoadingSize.large.value,
      color: AppColors.primary,
    ),
  );
}
