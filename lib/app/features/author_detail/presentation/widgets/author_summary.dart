part of '../author_detail_presentation_imports.dart';

class AuthorSummary extends StatelessWidget {
  final AuthorDetailState state;
  final VoidCallback onRetry;
  final VoidCallback onBioExpanded;
  final ExpandableTextActionView Function(bool, bool) bioActionView;

  const AuthorSummary({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onBioExpanded,
    required this.bioActionView,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.extraLarge.value,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: AuthorProfileHeader(
            displayName: state.displayName,
            photoUrl: state.author?.photoUrl,
            photoView: state.photoView,
          ),
        ),
        <AuthorSummaryView, Widget>{
          AuthorSummaryView.error: StatusMessage(
            message: state.errorMessage ?? AppStrings.authorDetailFailed,
            onRetry: onRetry,
          ),
          AuthorSummaryView.biography: AuthorBioSection(
            bio: state.biography,
            isExpanded: state.isBioExpanded,
            onExpandedChanged: (_) => onBioExpanded(),
            actionViewFor: bioActionView,
            lifeDateLabels: state.lifeDateLabels,
          ),
        }[state.summaryView]!,
      ],
    );
  }
}
