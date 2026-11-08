part of '../author_detail_presentation_imports.dart';

class AuthorBioSection extends StatelessWidget {
  const AuthorBioSection({
    super.key,
    required this.bio,
    required this.isExpanded,
    required this.onExpandedChanged,
    required this.actionViewFor,
    required this.lifeDateLabels,
  });

  final String bio;
  final bool isExpanded;
  final ValueChanged<bool> onExpandedChanged;
  final ExpandableTextActionView Function(bool, bool) actionViewFor;
  final List<String> lifeDateLabels;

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
      AuthorLifeDates(labels: lifeDateLabels),
      ExpandableText(
        text: bio,
        maxLines: AppSizes.expandableTextPreviewMaxLines,
        expanded: isExpanded,
        onExpandedChanged: onExpandedChanged,
        actionViewFor: actionViewFor,
      ),
    ],
  );
}
