import 'package:flutter/material.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/status_message.dart';
import '../cubit/author_detail_state.dart';
import 'author_bio_section.dart';
import 'author_profile_header.dart';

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
          child: AuthorProfileHeader(reference: state.reference, author: author),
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
