import 'dart:typed_data';

import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/app/common/widgets/reading_goal_dialog.dart';
import 'package:biblioteca/app/common/widgets/status_message.dart';
import 'package:biblioteca/core/constants/app_loading_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_button_model.dart';
import 'package:biblioteca/core/models/custom_container_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_profile_card_model.dart';
import 'package:biblioteca/core/models/custom_loading_model.dart';
import 'package:biblioteca/core/models/custom_text_field_model.dart';
import 'package:biblioteca/core/utils/app_validators.dart';
import 'package:biblioteca/core/widgets/custom_button.dart';
import 'package:biblioteca/core/widgets/custom_container.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_loading.dart';
import 'package:biblioteca/core/widgets/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../cubit/profile_cubit.dart';
import '../widgets/custom_profile_card.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback onSettings;

  const ProfilePage({super.key, required this.onSettings});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const _photoMaxWidth = 720.0;
  static const _photoQuality = 55;

  final _formKey = GlobalKey<FormState>();
  final _imagePicker = ImagePicker();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  Uint8List? _previewBytes;
  bool _didSeedFields = false;

  @override
  void initState() {
    super.initState();
    _seedFields(context.read<ProfileCubit>().state);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _seedFields(ProfileState state) {
    if (_didSeedFields) return;
    if (state.username.isEmpty &&
        state.email.isEmpty &&
        state.firstName.isEmpty &&
        state.lastName.isEmpty) {
      return;
    }
    _firstNameController.text = state.firstName;
    _lastNameController.text = state.lastName;
    _usernameController.text = state.username;
    _emailController.text = state.email;
    _didSeedFields = true;
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<ProfileCubit>().saveProfile(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      username: _usernameController.text,
    );
  }

  Future<void> _editAnnualReadingGoal() async {
    final cubit = context.read<ProfileCubit>();
    final goal = await ReadingGoalDialog.show(
      context,
      goal: cubit.state.annualReadingGoal,
    );
    if (goal == null || !mounted) return;
    await cubit.saveAnnualReadingGoal(goal: goal);
  }

  bool get _canUseCamera {
    final platform = Theme.of(context).platform;
    return platform == TargetPlatform.iOS || platform == TargetPlatform.android;
  }

  Future<void> _changePhoto() async {
    final cubit = context.read<ProfileCubit>();
    if (cubit.state.isUploadingPhoto || cubit.state.isSaving) return;

    final source = _canUseCamera
        ? await showCupertinoModalPopup<ImageSource>(
            context: context,
            builder: (sheetContext) => CupertinoActionSheet(
              actions: [
                CupertinoActionSheetAction(
                  onPressed: () =>
                      Navigator.of(sheetContext).pop(ImageSource.gallery),
                  child: const Text(AppStrings.profilePhotoGallery),
                ),
                CupertinoActionSheetAction(
                  onPressed: () =>
                      Navigator.of(sheetContext).pop(ImageSource.camera),
                  child: const Text(AppStrings.profilePhotoCamera),
                ),
              ],
              cancelButton: CupertinoActionSheetAction(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text(AppStrings.settingsCancel),
              ),
            ),
          )
        : ImageSource.gallery;
    if (source == null || !mounted) return;

    try {
      final picked = await _imagePicker.pickImage(
        source: source,
        maxWidth: _photoMaxWidth,
        imageQuality: _photoQuality,
      );
      if (picked == null || !mounted) return;
      final bytes = await picked.readAsBytes();
      if (!mounted || bytes.isEmpty) return;
      setState(() => _previewBytes = bytes);
      final saved = await cubit.uploadPhoto(bytes);
      if (!mounted || saved) return;
      setState(() => _previewBytes = null);
    } catch (_) {
      if (!mounted) return;
      setState(() => _previewBytes = null);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text(AppStrings.profilePhotoPickFailed)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == ProfileStatus.ready ||
            state.status == ProfileStatus.saved) {
          _seedFields(state);
        }

        final messenger = ScaffoldMessenger.of(context);
        if (state.status == ProfileStatus.saved) {
          _firstNameController.text = state.firstName;
          _lastNameController.text = state.lastName;
          _usernameController.text = state.username;
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text(AppStrings.profileUpdated)),
            );
          return;
        }
        if (state.status == ProfileStatus.goalSaved) {
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text(AppStrings.profileReadingGoalUpdated),
              ),
            );
          return;
        }
        if (state.status == ProfileStatus.failure && state.email.isNotEmpty) {
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.errorMessage ?? '')));
        }
      },
      child: Scaffold(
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
                  onPressed: widget.onSettings,
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state.status == ProfileStatus.loading && state.email.isEmpty) {
              return Center(
                child: CustomLoading(
                  model: CustomLoadingModel(size: AppLoadingSize.large.value),
                ),
              );
            }
            if (state.status == ProfileStatus.failure && state.email.isEmpty) {
              return StatusMessage(
                message: state.errorMessage ?? AppStrings.authErrorUnknown,
                action: CustomButton(
                  model: CustomButtonModel(
                    text: AppStrings.profileRetry,
                    onPressed: () => context.read<ProfileCubit>().load(),
                    backgroundColor: AppColors.terracotta,
                    foregroundColor: AppColors.white,
                    height: AppSizes.buttonHeight,
                  ),
                ),
              );
            }

            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppSpacing.medium.value,
                AppSpacing.medium.value,
                AppSpacing.medium.value,
                AppSizes.navBarContentClearance +
                    AppSizes.navBarHeight +
                    MediaQuery.viewPaddingOf(context).bottom,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: AppSpacing.large.value,
                  children: [
                    _buildAvatar(
                      colorScheme,
                      state.photoBytes,
                      state.isUploadingPhoto,
                    ),
                    CustomTextField(
                      model: CustomTextFieldModel(
                        controller: _firstNameController,
                        label: AppStrings.firstName,
                        hint: AppStrings.firstNameHint,
                        textInputAction: TextInputAction.next,
                        fillColor: AppColors.white,
                        prefixIcon: const CustomIcon(
                          model: CustomIconModel(icon: CupertinoIcons.person),
                        ),
                        validator: AppValidators.validateFirstName,
                      ),
                    ),
                    CustomTextField(
                      model: CustomTextFieldModel(
                        controller: _lastNameController,
                        label: AppStrings.lastName,
                        hint: AppStrings.lastNameHint,
                        textInputAction: TextInputAction.next,
                        fillColor: AppColors.white,
                        prefixIcon: const CustomIcon(
                          model: CustomIconModel(icon: CupertinoIcons.person),
                        ),
                        validator: AppValidators.validateLastName,
                      ),
                    ),
                    CustomTextField(
                      model: CustomTextFieldModel(
                        controller: _usernameController,
                        label: AppStrings.profileUsername,
                        hint: AppStrings.profileUsernameHint,
                        textInputAction: TextInputAction.done,
                        fillColor: AppColors.white,
                        prefixIcon: const CustomIcon(
                          model: CustomIconModel(icon: CupertinoIcons.person),
                        ),
                        validator: AppValidators.validateUsername,
                        onSubmitted: (_) => _save(),
                      ),
                    ),
                    CustomTextField(
                      model: CustomTextFieldModel(
                        controller: _emailController,
                        label: AppStrings.email,
                        hint: AppStrings.emailHint,
                        helperText: AppStrings.profileEmailLocked,
                        keyboardType: TextInputType.emailAddress,
                        readOnly: true,
                        enabled: false,
                        fillColor: AppColors.white,
                        prefixIcon: const CustomIcon(
                          model: CustomIconModel(icon: CupertinoIcons.mail),
                        ),
                      ),
                    ),
                    CustomButton(
                      model: CustomButtonModel(
                        text: AppStrings.profileSave,
                        onPressed: state.isUploadingPhoto ? null : _save,
                        backgroundColor: AppColors.terracotta,
                        foregroundColor: AppColors.white,
                        height: AppSizes.buttonHeight,
                        isExpanded: true,
                        isLoading: state.isSaving,
                      ),
                    ),
                    CustomProfileCard(
                      model: CustomProfileCardModel(
                        title: AppStrings.profileAnnualReadingGoal,
                        items: [
                          CustomProfileCardItemModel(
                            icon: CupertinoIcons.book,
                            title: AppStrings.profileAnnualReadingGoalValue
                                .replaceAll(
                                  '{count}',
                                  '${state.annualReadingGoal}',
                                ),
                            onTap: _editAnnualReadingGoal,
                          ),
                        ],
                      ),
                    ),
                    CustomProfileCard(
                      model: CustomProfileCardModel(
                        items: [
                          CustomProfileCardItemModel(
                            icon: state.emailVerified
                                ? CupertinoIcons.checkmark_seal
                                : CupertinoIcons.exclamationmark_circle,
                            title: state.emailVerified
                                ? AppStrings.profileEmailVerified
                                : AppStrings.profileEmailNotVerified,
                            showChevron: false,
                          ),
                          if (state.memberSince != null)
                            CustomProfileCardItemModel(
                              icon: CupertinoIcons.calendar,
                              title:
                                  '${AppStrings.profileMemberSince}: ${_formatDate(state.memberSince!)}',
                              showChevron: false,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  Widget _buildAvatar(
    ColorScheme colorScheme,
    Uint8List? photoBytes,
    bool isUploading,
  ) {
    final preview = _previewBytes;

    return Semantics(
      button: true,
      label: AppStrings.profileChangePhoto,
      child: GestureDetector(
        onTap: isUploading ? null : _changePhoto,
        child: SizedBox(
          width: AppSizes.profileAvatarSize,
          height: AppSizes.profileAvatarSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: _avatarImage(colorScheme, photoBytes, preview),
              ),
              if (isUploading)
                const Positioned.fill(child: _AvatarUploadOverlay()),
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

  Widget _avatarImage(
    ColorScheme colorScheme,
    Uint8List? photoBytes,
    Uint8List? preview,
  ) {
    final bytes = preview ?? photoBytes;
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
            size: AppSizes.profileAvatarIconSize,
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
        color: AppColors.charcoal.withValues(alpha: 0.4),
      ),
      child: const Center(
        child: CircularProgressIndicator(color: AppColors.white),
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
        width: AppSizes.profileAvatarBadgeSize,
        height: AppSizes.profileAvatarBadgeSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.terracotta,
          border: Border.all(
            color: AppColors.background,
            width: AppSizes.profileAvatarBadgeBorderWidth,
          ),
        ),
        child: const CustomIcon(
          model: CustomIconModel(
            icon: CupertinoIcons.camera_fill,
            size: AppSizes.profileAvatarBadgeIconSize,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
