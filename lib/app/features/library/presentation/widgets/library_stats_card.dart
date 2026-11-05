part of '../library_presentation_imports.dart';

class LibraryStatsCard extends StatelessWidget {
  const LibraryStatsCard({
    super.key,
    required this.label,
    required this.value,
    required this.accentColor,
  });

  final String label;
  final int value;
  final Color accentColor;

  @override
  Widget build(BuildContext context) => Expanded(
    child: CustomContainer(
      model: CustomContainerModel(
        padding: EdgeInsets.all(AppSpacing.compact.value),
        decoration: BoxDecoration(
          color: accentColor,
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
          border: Border.all(
            color: AppColors.white.withValues(alpha: AppOpacity.light.value),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              model: CustomTextModel(
                text: '$value',
                fontSize: AppFontSize.large.value,
                fontWeight: AppFontWeight.bold.value,
                color: AppColors.white,
              ),
            ),
            CustomText(
              model: CustomTextModel(
                text: label,
                fontSize: AppFontSize.tiny.value,
                color: AppColors.white,
                maxLines: AppSizes.libraryBookTitleMaxLines,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
