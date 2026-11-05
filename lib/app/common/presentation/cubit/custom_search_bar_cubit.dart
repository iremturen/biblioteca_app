import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomSearchBarState {
  const CustomSearchBarState({this.hasFocus = false, this.hasText = false});

  final bool hasFocus;
  final bool hasText;

  CustomSearchBarState copyWith({bool? hasFocus, bool? hasText}) =>
      CustomSearchBarState(
        hasFocus: hasFocus ?? this.hasFocus,
        hasText: hasText ?? this.hasText,
      );
}

class CustomSearchBarCubit extends Cubit<CustomSearchBarState> {
  CustomSearchBarCubit() : super(const CustomSearchBarState()) {
    focusNode.addListener(_onFocusChanged);
    controller.addListener(_onTextChanged);
  }

  final FocusNode focusNode = FocusNode();
  final TextEditingController controller = TextEditingController();

  void clear() => controller.clear();

  void _onFocusChanged() {
    if (focusNode.hasFocus == state.hasFocus) return;
    emit(state.copyWith(hasFocus: focusNode.hasFocus));
  }

  void _onTextChanged() {
    final hasText = controller.text.isNotEmpty;
    if (hasText == state.hasText) return;
    emit(state.copyWith(hasText: hasText));
  }

  @override
  Future<void> close() {
    focusNode.removeListener(_onFocusChanged);
    controller.removeListener(_onTextChanged);
    focusNode.dispose();
    controller.dispose();
    return super.close();
  }
}
