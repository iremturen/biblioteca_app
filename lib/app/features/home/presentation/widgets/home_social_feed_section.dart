part of '../home_presentation_imports.dart';

class HomeSocialFeedSection extends StatelessWidget {
  const HomeSocialFeedSection({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CommunityCubit, CommunityState>(
        builder: (context, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.small.value,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.large.value,
              ),
              child: const HomeSocialFeedHeader(),
            ),
            HomeSocialFeedContent(cubit: context.read<CommunityCubit>()),
          ],
        ),
      );
}
