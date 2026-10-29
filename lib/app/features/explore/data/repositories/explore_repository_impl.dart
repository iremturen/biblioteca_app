import '../../domain/repositories/explore_repository.dart';
import '../datasources/explore_data_source.dart';

class ExploreRepositoryImpl implements ExploreRepository {
  ExploreRepositoryImpl(this._dataSource);

  final ExploreDataSource _dataSource;

  @override
  Future<void> load() => _dataSource.load();
}
