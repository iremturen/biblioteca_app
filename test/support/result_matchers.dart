import 'package:biblioteca/core/errors/result.dart';
import 'package:flutter_test/flutter_test.dart';

T expectSuccess<T>(Result<T> result) {
  expect(result, isA<Success<T>>());
  return (result as Success<T>).value;
}

void expectFailure<T>(Result<T> result, Matcher failure) {
  expect(result, isA<Error<T>>());
  expect((result as Error<T>).failure, failure);
}
