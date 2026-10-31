import 'package:biblioteca/app/features/explore/presentation/cubit/category_books_search_cubit.dart';
import 'package:bloc_test/bloc_test.dart';

void main() {
  blocTest<CategoryBooksSearchCubit, String>(
    'stores the trimmed query',
    build: CategoryBooksSearchCubit.new,
    act: (cubit) => cubit.onQueryChanged('  art  '),
    expect: () => const ['art'],
  );
}
