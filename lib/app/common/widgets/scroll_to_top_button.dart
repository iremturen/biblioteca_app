import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'liquid_glass_menu_surface.dart';

class ScrollToTopButton extends StatelessWidget {
  const ScrollToTopButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return LiquidGlassMenuSurface(
      child: IconButton(
        onPressed: onPressed,
        icon: const Icon(CupertinoIcons.arrow_up),
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
