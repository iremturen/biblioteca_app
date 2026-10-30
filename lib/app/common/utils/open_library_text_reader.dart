/// Reads Open Library text values returned as a string or `{value: ...}` map.
String? readOpenLibraryText(Object? raw) {
  final String value;
  if (raw is String) {
    value = raw;
  } else if (raw is Map<String, dynamic> && raw['value'] is String) {
    value = raw['value'] as String;
  } else {
    return null;
  }
  final normalized = value.trim();
  return normalized.isEmpty ? null : normalized;
}
