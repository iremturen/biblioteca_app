import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_container_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_image_model.dart';
import 'package:biblioteca/core/models/custom_profile_card_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_container.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_image.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/custom_profile_card.dart';

class ProfilePage extends StatelessWidget {
  final String? email;
  final String? photoUrl;
  final bool emailVerified;
  final DateTime? memberSince;
  final VoidCallback onSettings;

  const ProfilePage({
    super.key,
    required this.onSettings,
    this.email,
    this.photoUrl,
    this.emailVerified = false,
    this.memberSince,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final email = this.email;
    final username = email?.split('@').first;
    final memberSince = this.memberSince;

    return Scaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          title: AppStrings.profileTitle,
          centerTitle: true,
          showDivider: true,
          actions: [
            CustomIcon(
              model: CustomIconModel(
                icon: CupertinoIcons.settings,
                size: AppSizes.appBarNotificaitonIconSize,
                color: colorScheme.onSurface,
                tooltip: AppStrings.settingsTitle,
                onPressed: onSettings,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.medium.value,
          AppSpacing.medium.value,
          AppSpacing.medium.value,
          AppSizes.profileBottomPadding,
        ),
        child: Column(
          spacing: AppSpacing.large.value,
          children: [
            _buildAvatar(colorScheme),
            if (username != null && username.isNotEmpty)
              CustomText(
                model: CustomTextModel(
                  text: username,
                  fontSize: AppFontSize.large.value,
                  fontWeight: AppFontWeight.bold.value,
                  color: colorScheme.onSurface,
                  textAlign: TextAlign.center,
                ),
              ),
            if (email != null)
              CustomText(
                model: CustomTextModel(
                  text: email,
                  fontSize: AppFontSize.medium.value,
                  fontWeight: AppFontWeight.medium.value,
                  color: colorScheme.onSurface,
                  textAlign: TextAlign.center,
                ),
              ),
            CustomProfileCard(
              model: CustomProfileCardModel(
                items: [
                  CustomProfileCardItemModel(
                    icon: emailVerified
                        ? CupertinoIcons.checkmark_seal
                        : CupertinoIcons.exclamationmark_circle,
                    title: emailVerified
                        ? AppStrings.profileEmailVerified
                        : AppStrings.profileEmailNotVerified,
                    showChevron: false,
                  ),
                  if (memberSince != null)
                    CustomProfileCardItemModel(
                      icon: CupertinoIcons.calendar,
                      title:
                          '${AppStrings.profileMemberSince}: ${_formatDate(memberSince)}',
                      showChevron: false,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  Widget _buildAvatar(ColorScheme colorScheme) {
    final photoUrl = this.photoUrl;

    if (photoUrl != null && photoUrl.isNotEmpty) {
      return CustomImage(
        model: CustomImageModel(
          imageUrl: photoUrl,
          width: AppSizes.profileAvatarSize,
          height: AppSizes.profileAvatarSize,
          borderRadius: BorderRadius.circular(AppSizes.profileAvatarSize),
        ),
      );
    }

    return CustomContainer(
      model: CustomContainerModel(
        width: AppSizes.profileAvatarSize,
        height: AppSizes.profileAvatarSize,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.softSage,
        ),
        child: CustomIcon(
          model: CustomIconModel(
            icon: CupertinoIcons.person_fill,
            size: AppSizes.profileAvatarIconSize,
            color: colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
