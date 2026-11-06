part of '../author_detail_presentation_imports.dart';

class AuthorLifeDates extends StatelessWidget {
  final List<String> dates;

  const AuthorLifeDates({super.key, required this.dates});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.small.value,
      runSpacing: AppSpacing.small.value,
      children: [
        for (final date in dates)
          CustomChip(
            label: date,
            backgroundColor: AppColors.background,
            textColor: AppColors.warmGray,
            borderColor: AppColors.borderGray,
            fontSize: AppFontSize.tiny,
          ),
      ],
    );
  }
}
