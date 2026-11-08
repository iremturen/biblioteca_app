part of '../author_detail_presentation_imports.dart';

class AuthorDetailPage extends StatelessWidget {
  const AuthorDetailPage({super.key, required this.reference});

  final AuthorReference reference;

  @override
  Widget build(BuildContext context) {
    return const CustomScaffold(
      constrainBody: true,
      appBar: CustomAppBar(
        model: CustomAppBarModel(
          leading: CustomAppBarBackButton(),
          bottom: CustomAppBarDivider(),
        ),
      ),
      body: AuthorDetailBody(),
    );
  }
}
