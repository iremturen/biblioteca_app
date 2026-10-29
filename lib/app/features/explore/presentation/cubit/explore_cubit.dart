import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/explore_repository.dart';

enum ExploreStatus { initial, loading, success, empty, failure }

class ExploreState {
  const ExploreState({this.status = ExploreStatus.initial, this.errorMessage});

  final ExploreStatus status;
  final String? errorMessage;
}

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._repository) : super(const ExploreState());

  final ExploreRepository _repository;

  Future<void> load() => _repository.load();
}
