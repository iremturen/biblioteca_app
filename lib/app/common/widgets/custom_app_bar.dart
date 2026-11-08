part of 'common_widgets_imports.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.model});

  final CustomAppBarModel model;

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (model.bottom?.preferredSize.height ?? 0),
  );

  @override
  Widget build(BuildContext context) => AppBar(
    backgroundColor: model.backgroundColor,
    centerTitle: model.centerTitle,
    automaticallyImplyLeading: false,
    leading: model.leading,
    title: model.title,
    actions: model.actions,
    bottom: model.bottom,
  );
}

class CustomAppBarTitle extends StatelessWidget {
  const CustomAppBarTitle({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => CustomText(
    model: CustomTextModel(
      text: text,
      fontSize: AppFontSize.large.value,
      fontWeight: AppFontWeight.bold.value,
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );
}

class CustomAppBarBackButton extends StatelessWidget {
  const CustomAppBarBackButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => CustomIcon(
    model: CustomIconModel(
      icon: CupertinoIcons.chevron_back,
      color: Theme.of(context).colorScheme.onSurface,
      onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
    ),
  );
}

class CustomAppBarDivider extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBarDivider({super.key});

  @override
  Size get preferredSize => Size.fromHeight(AppBorderWidth.thin.value);

  @override
  Widget build(BuildContext context) => Divider(
    height: AppBorderWidth.thin.value,
    thickness: AppBorderWidth.thin.value,
    color: AppColors.borderGray,
  );
}
