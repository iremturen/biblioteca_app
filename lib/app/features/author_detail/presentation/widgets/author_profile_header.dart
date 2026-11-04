import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';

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
