part of 'library_presentation_imports.dart';

VoidCallback? libraryActionCallback(bool isBusy, VoidCallback action) =>
    isBusy ? null : action;

Future<void> saveProgressIfSelected(
  (int, int)? pages,
  Future<bool> Function((int, int)) onSave,
) async {
  if (pages == null) return;
  await onSave(pages);
}

void invokeIfPresent<T>(T? value, ValueChanged<T> action) {
  if (value != null) action(value);
}
