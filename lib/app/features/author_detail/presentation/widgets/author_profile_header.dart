part of '../author_detail_presentation_imports.dart';

class AuthorProfileHeader extends StatelessWidget {
  final AuthorReference reference;
  final Author? author;

  const AuthorProfileHeader({
    super.key,
    required this.reference,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayName = author?.name.isNotEmpty == true
        ? author!.name
        : reference.name;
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
            child: author?.photoUrl == null
                ? CustomIcon(
                    model: CustomIconModel(
                      icon: Icons.person_rounded,
                      size: AppLoadingSize.large.value,
                      color: AppColors.primary,
                    ),
                  )
                : CachedNetworkImage(
                    imageUrl: author!.photoUrl!,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => CustomIcon(
                      model: CustomIconModel(
                        icon: Icons.person_rounded,
                        size: AppLoadingSize.large.value,
                        color: AppColors.primary,
                      ),
                    ),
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
}
