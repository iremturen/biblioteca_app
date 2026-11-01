import 'failure.dart';

/// Bir işlemin başarı veya hata sonucunu tür güvenli biçimde taşır.
sealed class Result<T> {
  const Result();
}

/// Başarılı işlemin döndürdüğü değeri taşır.
final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

/// Başarısız işlemin Failure nedenini taşır.
final class Error<T> extends Result<T> {
  const Error(this.failure);

  final Failure failure;
}

/// Başarılı olup anlamlı bir veri döndürmeyen işlemi temsil eder.
final class Unit {
  const Unit();
}
