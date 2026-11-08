part of 'common_widgets_imports.dart';

abstract final class AppSnackBar {
  AppSnackBar._();

  static void show(BuildContext context, {required String message}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: CustomText(model: CustomTextModel(text: message)),
        ),
      );
  }
}
