part of '../author_detail_presentation_imports.dart';

class AuthorBioSection extends StatelessWidget {
  const AuthorBioSection({
    super.key,
    required this.bio,
    required this.isExpanded,
    required this.onExpandedChanged,
    this.birthDate,
    this.deathDate,
  });

  final String? bio;
  final bool isExpanded;
  final ValueChanged<bool> onExpandedChanged;
  final String? birthDate;
  final String? deathDate;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.small.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: AppStrings.authorAbout,
          fontSize: AppFontSize.large.value,
          fontWeight: AppFontWeight.bold.value,
        ),
      ),
      if (birthDate != null || deathDate != null)
        AuthorLifeDates(birthDate: birthDate, deathDate: deathDate),
      ExpandableText(
        text: bio ?? AppStrings.authorNoBiography,
        maxLines: AppSizes.expandableTextPreviewMaxLines,
        expanded: isExpanded,
        onExpandedChanged: onExpandedChanged,
      ),
    ],
  );
}
