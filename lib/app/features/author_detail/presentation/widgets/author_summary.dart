part of '../author_detail_presentation_imports.dart';

class AuthorSummary extends StatelessWidget {
  final AuthorDetailState state;
  final VoidCallback onRetry;
  final VoidCallback onBioExpanded;

  const AuthorSummary({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onBioExpanded,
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
            photoUrl: state.photoUrl,
          ),
        ),
        <AuthorDetailView, Widget>{
          AuthorDetailView.loading: const SizedBox.shrink(),
          AuthorDetailView.failure: StatusMessage(
            message: state.errorMessage ?? AppStrings.authorDetailFailed,
            onRetry: onRetry,
          ),
          AuthorDetailView.content: AuthorBioSection(
            bio: state.author?.bio,
            isExpanded: state.isBioExpanded,
            onExpandedChanged: (_) => onBioExpanded(),
            lifeDates: state.lifeDates,
          ),
        }[state.summaryView]!,
      ],
    );
  }
}
