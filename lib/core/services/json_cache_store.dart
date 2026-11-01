import 'dart:convert';

import 'package:hive_ce/hive.dart';

/// JSON verilerini Hive kutusunda kayıt zamanıyla saklar ve okur.
class JsonCacheStore {
  const JsonCacheStore(this._box);

  final Box<String> _box;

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

/// Önbellekten okunan değeri ve kaydedilme zamanını taşır.
class CachedJsonEntry<T> {
  const CachedJsonEntry(this.savedAt, this.value);

  final DateTime savedAt;
  final T value;

  bool isFresh(Duration maxAge, {DateTime? now}) {
    return (now ?? DateTime.now()).difference(savedAt) < maxAge;
  }
}
