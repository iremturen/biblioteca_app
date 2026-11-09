part of '../../profile_presentation_imports.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.photoBytes,
    required this.imageView,
    required this.decorationView,
    required this.tapView,
  });

  final Uint8List? photoBytes;
  final ProfileAvatarImageView imageView;
  final ProfileAvatarDecorationView decorationView;
  final ProfileAvatarTapView tapView;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: AppStrings.profileChangePhoto,
      child: GestureDetector(
        onTap: <ProfileAvatarTapView, VoidCallback?>{
          ProfileAvatarTapView.enabled: () =>
              ProfileAvatarPhotoPicker.change(context),
          ProfileAvatarTapView.disabled: null,
        }[tapView],
        child: SizedBox(
          width: AppSizes.profileAvatarSize,
          height: AppSizes.profileAvatarSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(child: _avatarImage(colorScheme)),
              ...<ProfileAvatarDecorationView, List<Widget>>{
                ProfileAvatarDecorationView.none: const [],
                ProfileAvatarDecorationView.uploading: const [
                  Positioned.fill(child: _AvatarUploadOverlay()),
                ],
                ProfileAvatarDecorationView.editable: const [
                  Positioned(right: 0, bottom: 0, child: _AvatarCameraBadge()),
                ],
                ProfileAvatarDecorationView.uploadingEditable: const [
                  Positioned.fill(child: _AvatarUploadOverlay()),
                  Positioned(right: 0, bottom: 0, child: _AvatarCameraBadge()),
                ],
              }[decorationView]!,
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarImage(ColorScheme colorScheme) {
    return <ProfileAvatarImageView, Widget Function()>{
      ProfileAvatarImageView.photo: () => ClipOval(
        child: Image.memory(
          photoBytes!,
          width: AppSizes.profileAvatarSize,
          height: AppSizes.profileAvatarSize,
          fit: BoxFit.cover,
        ),
      ),
      ProfileAvatarImageView.placeholder: () => CustomContainer(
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
      ),
    }[imageView]!();
  }
}
