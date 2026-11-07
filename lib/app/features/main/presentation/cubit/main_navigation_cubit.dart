import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../library/presentation/cubit/library_cubit.dart';

enum MainTab { home, explore, library, reviews, profile }

/// Ana gezinme ekranının işlemlerini ve state geçişlerini yönetir.
class MainNavigationCubit extends Cubit<MainTab> {
  MainNavigationCubit(this._libraryCubit) : super(MainTab.home);

  final LibraryCubit _libraryCubit;

  int get currentIndex => MainTab.values.indexOf(state);

  bool get requiresLibrary => switch (state) {
    MainTab.home || MainTab.explore => false,
    MainTab.library || MainTab.reviews || MainTab.profile => true,
  };

  void selectTab(int index) {
    if (index < 0 || index >= MainTab.values.length) return;
    final tab = MainTab.values[index];
    if (tab == state) return;
    emit(tab);
    _loadLibraryForSelectedTab();
  }

  void openReadingShelf() {
    _libraryCubit.selectFilter(LibraryFilter.reading);
    selectTab(MainTab.library.index);
  }

  void _loadLibraryForSelectedTab() {
    final status = _libraryCubit.state.status;
    final shouldLoad =
        status == LibraryLoadStatus.initial ||
        status == LibraryLoadStatus.failure;
    if (requiresLibrary && shouldLoad) _libraryCubit.load();
  }
}
