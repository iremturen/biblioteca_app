import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../library/presentation/cubit/library_cubit.dart';

/// Ana gezinme ekranının işlemlerini ve state geçişlerini yönetir.
class MainNavigationCubit extends Cubit<int> {
  MainNavigationCubit() : super(0);

  void selectTab(int index, {required LibraryCubit libraryCubit}) {
    if (index == state) return;
    emit(index);
    if (index == 2 || index == 3) _loadLibraryWhenNeeded(libraryCubit);
  }

  void showReadingShelf(LibraryCubit libraryCubit) {
    libraryCubit.selectFilter(LibraryFilter.reading);
    selectTab(2, libraryCubit: libraryCubit);
  }

  void _loadLibraryWhenNeeded(LibraryCubit cubit) {
    if (cubit.state.status == LibraryLoadStatus.initial ||
        cubit.state.status == LibraryLoadStatus.failure) {
      cubit.load();
    }
  }
}
