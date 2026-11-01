import 'package:flutter_bloc/flutter_bloc.dart';

/// Ana gezinme ekranının işlemlerini ve state geçişlerini yönetir.
class MainNavigationCubit extends Cubit<int> {
  MainNavigationCubit() : super(0);

  void selectTab(int index) {
    if (index == state) return;
    emit(index);
  }
}
