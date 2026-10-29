import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../domain/models/author.dart';
import '../../domain/models/author_reference.dart';

class AuthorProfileHeader extends StatelessWidget {
  const AuthorProfileHeader({
    super.key,
    required this.reference,
    required this.author,
  });

  final AuthorReference reference;
  final Author? author;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayName = author?.name.isNotEmpty == true
        ? author!.name
        : reference.name;
    final dates = [
      if (author?.birthDate case final value?)
        '${AppStrings.authorBorn} $value',
      if (author?.deathDate case final value?)
        '${AppStrings.authorDied} $value',
    ];

    return Column(
      spacing: AppSpacing.medium.value,
      children: [
        Container(
          width: AppSizes.authorPhotoSize,
          height: AppSizes.authorPhotoSize,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.softSage,
            border: Border.all(color: AppColors.warmBrown, width: 2),
          ),
          child: author?.photoUrl == null
              ? const CustomIcon(
                  model: CustomIconModel(
                    icon: Icons.person_rounded,
                    size: AppSizes.authorPhotoIconSize,
                    color: AppColors.warmBrown,
                  ),
                )
              : CachedNetworkImage(
                  imageUrl: author!.photoUrl!,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => const CustomIcon(
                    model: CustomIconModel(
                      icon: Icons.person_rounded,
                      size: AppSizes.authorPhotoIconSize,
                      color: AppColors.warmBrown,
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
        if (dates.isNotEmpty)
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.small.value,
            runSpacing: AppSpacing.small.value,
            children: dates
                .map((date) => _AuthorDateChip(label: date))
                .toList(),
          ),
      ],
    );
  }
}

class _AuthorDateChip extends StatelessWidget {
  const _AuthorDateChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Chip(
    backgroundColor: AppColors.softSage,
    side: BorderSide.none,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.circular.value),
    ),
    label: CustomText(
      model: CustomTextModel(
        text: label,
        fontSize: AppFontSize.tiny.value,
        color: AppColors.primary,
      ),
    ),
  );
}
