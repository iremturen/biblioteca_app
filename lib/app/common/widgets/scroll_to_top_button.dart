part of 'common_widgets_imports.dart';

class ScrollToTopButton extends StatelessWidget {
  const ScrollToTopButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return LiquidGlassMenuSurface(
      child: IconButton(
        onPressed: onPressed,
        icon: const CustomIcon(
          model: CustomIconModel(icon: CupertinoIcons.arrow_up),
        ),
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
