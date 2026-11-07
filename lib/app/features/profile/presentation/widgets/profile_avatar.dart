import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:biblioteca/app/common/widgets/app_snack_bar.dart';

import '../../../../../core/constants/app_loading_size.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_loading_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/profile_cubit.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.photoBytes,
    required this.isUploading,
    required this.isSaving,
    this.editable = true,
  });

  final Uint8List? photoBytes;
  final bool isUploading;
  final bool isSaving;
  final bool editable;

  bool _canUseCamera(BuildContext context) {
    final platform = Theme.of(context).platform;
    return platform == TargetPlatform.iOS || platform == TargetPlatform.android;
  }

  Future<void> _changePhoto(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    if (isUploading || isSaving) return;

    final source = _canUseCamera(context)
        ? await showCupertinoModalPopup<ImageSource>(
            context: context,
            builder: (sheetContext) => CupertinoActionSheet(
              actions: [
                CupertinoActionSheetAction(
                  onPressed: () =>
                      Navigator.of(sheetContext).pop(ImageSource.gallery),
                  child: const CustomText(
                    model: CustomTextModel(
                      text: AppStrings.profilePhotoGallery,
                    ),
                  ),
                ),
                CupertinoActionSheetAction(
                  onPressed: () =>
                      Navigator.of(sheetContext).pop(ImageSource.camera),
                  child: const CustomText(
                    model: CustomTextModel(text: AppStrings.profilePhotoCamera),
                  ),
                ),
              ],
              cancelButton: CupertinoActionSheetAction(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const CustomText(
                  model: CustomTextModel(text: AppStrings.settingsCancel),
                ),
              ),
            ),
          )
        : ImageSource.gallery;
    if (source == null || !context.mounted) return;

    try {
      final picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: AppSizes.profilePhotoMaxWidth,
        imageQuality: AppSizes.profilePhotoQuality,
      );
      if (picked == null || !context.mounted) return;
      final bytes = await picked.readAsBytes();
      if (!context.mounted || bytes.isEmpty) return;
      await cubit.uploadPhoto(bytes);
    } catch (_) {
      if (!context.mounted) return;
      AppSnackBar.show(
        context,
        host: context.read<ProfileCubit>(),
        message: AppStrings.profilePhotoPickFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: AppStrings.profileChangePhoto,
      child: GestureDetector(
        onTap: editable && !isUploading && !isSaving
            ? () => _changePhoto(context)
            : null,
        child: SizedBox(
          width: AppSizes.profileAvatarSize,
          height: AppSizes.profileAvatarSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(child: _avatarImage(colorScheme, photoBytes)),
              if (isUploading)
                const Positioned.fill(child: _AvatarUploadOverlay()),
              if (editable)
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: _AvatarCameraBadge(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarImage(ColorScheme colorScheme, Uint8List? photoBytes) {
    final bytes = photoBytes;
    if (bytes != null && bytes.isNotEmpty) {
      return ClipOval(
        child: Image.memory(
          bytes,
          width: AppSizes.profileAvatarSize,
          height: AppSizes.profileAvatarSize,
          fit: BoxFit.cover,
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
            size: AppLoadingSize.large.value,
            color: colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

class _AvatarUploadOverlay extends StatelessWidget {
  const _AvatarUploadOverlay();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.charcoal.withValues(
          alpha: AppSizes.profileScrimOpacity,
        ),
      ),
      child: Center(
        child: CustomLoading(
          model: CustomLoadingModel(
            size: AppLoadingSize.medium.value,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}

class _AvatarCameraBadge extends StatelessWidget {
  const _AvatarCameraBadge();

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      model: CustomContainerModel(
        width: AppLoadingSize.medium.value,
        height: AppLoadingSize.medium.value,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.terracotta,
          border: Border.all(
            color: AppColors.background,
            width: AppBorderWidth.thick.value,
          ),
        ),
        child: CustomIcon(
          model: CustomIconModel(
            icon: CupertinoIcons.camera_fill,
            size: AppFontSize.medium.value,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
