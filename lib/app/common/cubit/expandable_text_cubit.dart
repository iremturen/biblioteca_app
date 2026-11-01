import 'package:flutter_bloc/flutter_bloc.dart';

/// ExpandableText bileşeninin açık veya kapalı durumunu yönetir.
class ExpandableTextCubit extends Cubit<bool> {
  ExpandableTextCubit() : super(false);

  void toggle() => emit(!state);
}
