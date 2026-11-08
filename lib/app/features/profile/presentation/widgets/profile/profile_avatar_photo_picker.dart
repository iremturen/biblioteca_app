part of '../../profile_presentation_imports.dart';

abstract final class ProfileAvatarPhotoPicker {
  static Future<void> change(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    final view = cubit.photoSourceSelectionView(Theme.of(context).platform);
    final source =
        await <
          ProfilePhotoSourceSelectionView,
          Future<ImageSource?> Function()
        >{
          ProfilePhotoSourceSelectionView.sourcePicker: () =>
              showCupertinoModalPopup<ImageSource>(
                context: context,
                builder: (sheetContext) => CupertinoActionSheet(
                  actions: [
                    _sourceAction(
                      sheetContext,
                      source: ImageSource.gallery,
                      label: AppStrings.profilePhotoGallery,
                    ),
                    _sourceAction(
                      sheetContext,
                      source: ImageSource.camera,
                      label: AppStrings.profilePhotoCamera,
                    ),
                  ],
                  cancelButton: CupertinoActionSheetAction(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const CustomText(
                      model: CustomTextModel(text: AppStrings.settingsCancel),
                    ),
                  ),
                ),
              ),
          ProfilePhotoSourceSelectionView.gallery: () async =>
              ImageSource.gallery,
        }[view]!();
    await cubit.pickAndUploadPhoto(source);
  }

  static CupertinoActionSheetAction _sourceAction(
    BuildContext context, {
    required ImageSource source,
    required String label,
  }) => CupertinoActionSheetAction(
    onPressed: () => Navigator.of(context).pop(source),
    child: CustomText(model: CustomTextModel(text: label)),
  );
}
