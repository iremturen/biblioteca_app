import 'package:flutter_bloc/flutter_bloc.dart';

/// Keşif ekranının işlemlerini ve state geçişlerini yönetir.
class CategoryBooksSearchCubit extends Cubit<String> {
  CategoryBooksSearchCubit() : super('');

  void onQueryChanged(String query) => emit(query.trim());
}
