part of '../author_detail_presentation_imports.dart';

class AuthorDetailPage extends StatelessWidget {
  const AuthorDetailPage({super.key, required this.reference});

  final AuthorReference reference;

  @override
  Widget build(BuildContext context) {
    return const CustomScaffold(
      appBar: CustomAppBar(
        model: CustomAppBarModel(showBackButton: true, showDivider: true),
      ),
      body: AuthorDetailBody(),
    );
  }
}
