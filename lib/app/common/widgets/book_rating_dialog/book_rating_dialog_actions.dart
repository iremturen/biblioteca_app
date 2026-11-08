part of '../common_widgets_imports.dart';

class BookRatingDialogActions extends StatelessWidget {
  const BookRatingDialogActions({
    super.key,
    required this.onCancel,
    required this.onConfirm,
  });

  final VoidCallback onCancel;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) => AppDialogActions(
    cancelLabel: AppStrings.libraryProgressCancel,
    confirmContent: FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.small.value,
        children: const [
          CustomIcon(model: CustomIconModel(icon: Icons.check_rounded)),
          CustomText(
            model: CustomTextModel(text: AppStrings.libraryRatingSave),
          ),
        ],
      ),
    ),
    onCancel: onCancel,
    onConfirm: onConfirm,
  );
}
