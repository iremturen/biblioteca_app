part of '../author_detail_presentation_imports.dart';

class AuthorLifeDates extends StatelessWidget {
  final List<String> labels;

  const AuthorLifeDates({super.key, required this.labels});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.small.value,
      runSpacing: AppSpacing.small.value,
      children: labels
          .map(
            (label) => CustomChip(
              model: CustomChipModel(
                label: label,
                backgroundColor: AppColors.background,
                textColor: AppColors.warmGray,
                borderColor: AppColors.borderGray,
                fontSize: AppFontSize.tiny,
              ),
            ),
          )
          .toList(),
    );
  }
}
