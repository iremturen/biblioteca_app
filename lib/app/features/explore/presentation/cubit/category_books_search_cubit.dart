import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryBooksSearchCubit extends Cubit<String> {
  CategoryBooksSearchCubit() : super('');

  void onQueryChanged(String query) => emit(query.trim());
}
