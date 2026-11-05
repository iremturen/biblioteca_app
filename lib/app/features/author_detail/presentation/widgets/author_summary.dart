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
    final author = state.author;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.extraLarge.value,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: AuthorProfileHeader(
            reference: state.reference,
            author: author,
          ),
        ),
        if (state.status == AuthorDetailStatus.failure)
          StatusMessage(
            message: state.errorMessage ?? AppStrings.authorDetailFailed,
            onRetry: onRetry,
          )
        else
          AuthorBioSection(
            bio: author?.bio,
            isExpanded: state.isBioExpanded,
            onExpandedChanged: (_) => onBioExpanded(),
            birthDate: author?.birthDate,
            deathDate: author?.deathDate,
          ),
      ],
    );
  }
}
