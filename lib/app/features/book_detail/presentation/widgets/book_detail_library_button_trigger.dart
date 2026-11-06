part of '../book_detail_presentation_imports.dart';

class BookDetailLibraryButtonTrigger extends StatelessWidget {
  const BookDetailLibraryButtonTrigger({
    super.key,
    required this.controller,
    required this.isMutating,
    required this.isSaved,
    required this.label,
  });

  final MenuController controller;
  final bool isMutating;
  final bool isSaved;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
        onTap: <bool, VoidCallback?>{
          true: null,
          false: <bool, VoidCallback>{
            true: controller.close,
            false: controller.open,
          }[controller.isOpen]!,
        }[isMutating],
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.medium.value,
              vertical: AppSpacing.small.value,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSpacing.small.value,
              children: [
                CustomIcon(
                  model: CustomIconModel(
                    icon: <bool, IconData>{
                      true: Icons.bookmark_added_outlined,
                      false: Icons.bookmark_add_outlined,
                    }[isSaved]!,
                    color: AppColors.white,
                  ),
                ),
                CustomText(
                  model: CustomTextModel(text: label, color: AppColors.white),
                ),
                const CustomIcon(
                  model: CustomIconModel(
                    icon: Icons.keyboard_arrow_down_rounded,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
