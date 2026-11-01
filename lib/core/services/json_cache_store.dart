import 'dart:convert';

import 'package:hive_ce/hive.dart';

class JsonCacheStore {
  const JsonCacheStore(this._box);

  final Box<String> _box;

  /// Hive'daki JSON kaydını [decode] callback'iyle [T] tipine dönüştürerek okur.
  ///
  /// Kayıt yoksa, bozuksa veya zaman damgası çözümlenemiyorsa `null` döndürür.
  CachedJsonEntry<T>? read<T>(
    String key, {
    required T Function(Map<String, dynamic> json) decode,
  }) {
    final rawValue = _box.get(key);
    if (rawValue == null) return null;

    try {
      final record = jsonDecode(rawValue);
      if (record is! Map<String, dynamic>) return null;

      final savedAt = DateTime.tryParse(record['savedAt'] as String? ?? '');
      if (savedAt == null) return null;

      final data = Map<String, dynamic>.from(record)..remove('savedAt');
      return CachedJsonEntry(savedAt, decode(data));
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  /// [encode] callback'iyle JSON'a çevirip kayıt zamanıyla birlikte Hive'a yazar.
  Future<void> write<T>(
    String key,
    T value, {
    required Map<String, Object?> Function(T value) encode,
  }) async {
    await _box.put(
      key,
      jsonEncode({
        ...encode(value),
        'savedAt': DateTime.now().toIso8601String(),
      }),
    );
  }

  Future<void> delete(String key) => _box.delete(key);
}

class CachedJsonEntry<T> {
  const CachedJsonEntry(this.savedAt, this.value);

  final DateTime savedAt;
  final T value;

  /// Cache kaydının [maxAge] süresine göre güncel olup olmadığını kontrol eder.
  ///
  /// Testlerde sabit zaman kullanabilmek için isteğe bağlı [now] kabul eder.
  bool isFresh(Duration maxAge, {DateTime? now}) {
    return (now ?? DateTime.now()).difference(savedAt) < maxAge;
  }
}
