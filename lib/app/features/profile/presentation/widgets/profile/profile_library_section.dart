part of '../../profile_presentation_imports.dart';

class ProfileLibrarySection extends StatelessWidget {
  const ProfileLibrarySection({
    super.key,
    required this.view,
    required this.shelves,
  });

  final ProfileLibraryView view;
  final List<ProfileLibraryShelfPresentation> shelves;

  @override
  Widget build(BuildContext context) {
    final content = <ProfileLibraryView, Widget>{
      ProfileLibraryView.loading: CustomLoading(
        model: CustomLoadingModel(
          size: AppLoadingSize.large.value,
          color: AppColors.primary,
        ),
      ),
      ProfileLibraryView.empty: const CustomText(
        model: CustomTextModel(
          text: AppStrings.profileLibraryEmpty,
          color: AppColors.warmGray,
        ),
      ),
      ProfileLibraryView.shelves: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: shelves.length,
        itemBuilder: (context, index) {
          final shelf = shelves[index];
          return ProfileLibraryShelfRow(label: shelf.label, books: shelf.books);
        },
      ),
    };
    return <ProfileLibraryView, Widget Function()>{
      ProfileLibraryView.loading: () => Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: Center(child: content[ProfileLibraryView.loading]),
      ),
      ProfileLibraryView.empty: () => Padding(
        padding: EdgeInsets.all(AppSpacing.large.value),
        child: Center(child: content[ProfileLibraryView.empty]),
      ),
      ProfileLibraryView.shelves: () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.large.value,
        children: [content[ProfileLibraryView.shelves]!],
      ),
    }[view]!();
  }
}
