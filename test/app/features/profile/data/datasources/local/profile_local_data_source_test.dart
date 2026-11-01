import 'dart:typed_data';

import 'package:biblioteca/app/features/profile/data/datasources/local/profile_local_data_source.dart';
import 'package:biblioteca/app/features/profile/domain/models/user_profile.dart';
import 'package:biblioteca/core/services/json_cache_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _MemoryBox extends Fake implements Box<String> {
  final stored = <String, String>{};

  @override
  String? get(dynamic key, {String? defaultValue}) =>
      stored[key] ?? defaultValue;

  @override
  Future<void> put(dynamic key, String value) async {
    stored[key as String] = value;
  }

  @override
  Future<void> delete(dynamic key) async {
    stored.remove(key);
  }
}

void main() {
  test(
    'stores a profile for one account and deletes only that account',
    () async {
      final local = ProfileLocalDataSource(JsonCacheStore(_MemoryBox()));
      final profile = UserProfile(
        firstName: 'Ada',
        lastName: 'Lovelace',
        username: 'ada',
        email: 'ada@mail.com',
        hasDisplayName: true,
        photoBytes: Uint8List.fromList(const [1, 2, 3]),
        emailVerified: true,
        memberSince: DateTime.utc(2026, 1, 2),
        annualReadingGoal: 24,
      );

      await local.write('user-1', profile);
      await local.write('user-2', profile);

      final cached = local.read('user-1')?.value;
      expect(cached?.firstName, 'Ada');
      expect(cached?.photoBytes, Uint8List.fromList(const [1, 2, 3]));
      expect(cached?.emailVerified, isTrue);
      expect(cached?.memberSince, DateTime.utc(2026, 1, 2));
      expect(cached?.annualReadingGoal, 24);

      await local.delete('user-1');

      expect(local.read('user-1'), isNull);
      expect(local.read('user-2'), isNotNull);
    },
  );
}
