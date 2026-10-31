String stringOrEmpty(Object? value) => value is String ? value : '';

List<String> stringList(Object? value) =>
    value is List ? value.whereType<String>().toList() : const [];

int? intOrNull(Object? value) => value is num ? value.toInt() : null;

int intOrZero(Object? value) => value is num ? value.toInt() : 0;
